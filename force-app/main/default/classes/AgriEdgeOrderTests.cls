@IsTest
public class AgriEdgeOrderTests {

    // TEST DATA SETUP
    @testSetup
    static void createTestData() {

        // Create test user
        Profile platformProfile = [
            SELECT Id
            FROM Profile
            WHERE Name = 'Platform 1'
            LIMIT 1
        ];

        User testUser = new User(
            FirstName = 'AgriEdge',
            LastName = 'Tester',
            Alias = 'agritest',
            Email = 'agritest@example.com',
            Username = 'agritest' + DateTime.now().getTime() + '@example.com',
            TimeZoneSidKey = 'Asia/Kolkata',
            LocaleSidKey = 'en_US',
            EmailEncodingKey = 'UTF-8',
            LanguageLocaleKey = 'en_US',
            ProfileId = platformProfile.Id
        );

        insert testUser;

        // Create Product
        Product2 product = new Product2(
            Name = 'Test Product',
            IsActive = true
        );
        insert product;

        // Create Account
        Account customer = new Account(
            Name = 'AgriEdge Test Customer'
        );
        insert customer;

        // Create Contact
        Contact customerContact = new Contact(
            LastName = 'Test Contact',
            AccountId = customer.Id,
            Email = 'agriedge@example.com'
        );
        insert customerContact;

        // Create Order
        AgriEdge_Order__c testOrder =
            new AgriEdge_Order__c(
                Customer__c = customer.Id,
                Order_Date__c = System.now(),
                Order_Status__c = 'New',
                Payment_Status__c = 'Pending',
                Shipping_Address__c = 'Test Address, Nellore'
            );

        insert testOrder;
    }

    // COMMON METHOD TO GET TEST ORDER
    static AgriEdge_Order__c getTestOrder() {

        return [
            SELECT Id, Customer__c, Order_Status__c,
                   Payment_Status__c, Total_Amount__c
            FROM AgriEdge_Order__c
            LIMIT 1
        ];
    }

    // TEST 1: ORDER TASK CREATOR
    @IsTest
    static void testOrderTaskCreator() {

        AgriEdge_Order__c order = getTestOrder();

        Test.startTest();

        OrderTaskCreator.createTaskForNewOrder(
            new List<Id>{ order.Id }
        );

        Test.stopTest();

        List<Task> tasks = [
            SELECT Id, WhatId, Priority
            FROM Task
            WHERE WhatId = :order.Id
        ];

        System.assert(
            !tasks.isEmpty(),
            'Task should be created for the order.'
        );

        System.assertEquals(
            'High',
            tasks[0].Priority
        );
    }

    // TEST 2: ORDER STATUS UPDATER
    @IsTest
    static void testOrderStatusUpdater() {

        AgriEdge_Order__c order = getTestOrder();

        Test.startTest();

        OrderStatusUpdater.updateOrderStatus(
            new Set<Id>{ order.Id }
        );

        Test.stopTest();

        AgriEdge_Order__c updatedOrder = getTestOrder();

        System.assertEquals(
            'Processing',
            updatedOrder.Order_Status__c,
            'Order status should be Processing.'
        );
    }

    // TEST 3: ORDER TOTAL UPDATER
    @IsTest
    static void testOrderTotalUpdater() {

        AgriEdge_Order__c order = getTestOrder();

        Product2 product = [
            SELECT Id
            FROM Product2
            WHERE Name = 'Test Product'
            LIMIT 1
        ];

        AgriEdge_OrderItem__c orderItem1 =
            new AgriEdge_OrderItem__c(
                Order__c = order.Id,
                Product__c = product.Id,
                Quantity__c = 2,
                Unit_Price__c = 25
            );

        AgriEdge_OrderItem__c orderItem2 =
            new AgriEdge_OrderItem__c(
                Order__c = order.Id,
                Product__c = product.Id,
                Quantity__c = 1,
                Unit_Price__c = 30
            );

        insert new List<AgriEdge_OrderItem__c>{
            orderItem1,
            orderItem2
        };

        Test.startTest();

        OrderTotalUpdater.updateOrderTotal(
            new Set<Id>{ order.Id }
        );

        Test.stopTest();

        AgriEdge_Order__c updatedOrder = [
            SELECT Total_Amount__c, Payment_Status__c
            FROM AgriEdge_Order__c
            WHERE Id = :order.Id
        ];

        System.assertEquals(
            Decimal.valueOf('80'),
            updatedOrder.Total_Amount__c,
            'Order total should be 80.'
        );

        System.assertEquals(
            'Pending',
            updatedOrder.Payment_Status__c
        );
    }

    // TEST 4: ORDER EMAIL SENDER
    @IsTest
    static void testSendOrderEmail() {

        AgriEdge_Order__c order = getTestOrder();

        Test.startTest();

        OrderEmailSender.sendOrderEmail(
            new Set<Id>{ order.Id }
        );

        System.assert(
            Limits.getEmailInvocations() > 0,
            'Email invocation should occur.'
        );

        Test.stopTest();
    }

    // TEST 5: SHIPMENT HELPER
    @IsTest
    static void testAgriEdgeOrderShipmentHelper() {

        AgriEdge_Order__c order = getTestOrder();

        Test.startTest();

        AgriEdgeOrderShipmentHelper.processOrders(
            new Set<Id>{ order.Id }
        );

        Test.stopTest();

        List<AgriEdge_Shipment__c> shipments = [
            SELECT Id, Order__c, Status__c, Tracking_Number__c
            FROM AgriEdge_Shipment__c
            WHERE Order__c = :order.Id
        ];

        System.assert(
            !shipments.isEmpty(),
            'Shipment should exist for the order.'
        );
    }

    // TEST 6: ORDER TRIGGER
    @IsTest
    static void testAgriEdgeOrderTrigger() {

        AgriEdge_Order__c order = getTestOrder();

        order.Payment_Status__c = 'Paid';

        Test.startTest();

        update order;

        Test.stopTest();

        AgriEdge_Order__c updatedOrder = [
            SELECT Id, Order_Status__c, Payment_Status__c
            FROM AgriEdge_Order__c
            WHERE Id = :order.Id
        ];

        System.assertEquals(
            'Delivered',
            updatedOrder.Order_Status__c,
            'Order status should become Delivered.'
        );
    }

    // TEST 7: ORDER TRIGGER HELPER
    @IsTest
    static void testAgriEdgeOrderTriggerHelper() {

        AgriEdgeOrderTriggerHelper.isTriggerExecuted = false;

        Boolean flagBeforeExecution =
            AgriEdgeOrderTriggerHelper.isTriggerExecuted;

        AgriEdgeOrderTriggerHelper.isTriggerExecuted = true;

        System.assertNotEquals(
            flagBeforeExecution,
            AgriEdgeOrderTriggerHelper.isTriggerExecuted,
            'Trigger execution flag should be toggled.'
        );

        AgriEdgeOrderTriggerHelper.isTriggerExecuted = false;
    }
}