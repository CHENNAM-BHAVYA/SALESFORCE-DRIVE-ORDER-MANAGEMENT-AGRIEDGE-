trigger AgriEdgeOrderTrigger on AgriEdge_Order__c (after insert, after update) {

    if (AgriEdgeOrderTriggerHelper.isTriggerExecuted) {
        return;
    }

    AgriEdgeOrderTriggerHelper.isTriggerExecuted = true;

    Set<Id> relevantOrderIds = new Set<Id>();
    List<AgriEdge_Order__c> ordersToUpdate =
        new List<AgriEdge_Order__c>();

    for (AgriEdge_Order__c order : Trigger.new) {

        AgriEdge_Order__c oldOrder = null;

        if (Trigger.isUpdate) {
            oldOrder = Trigger.oldMap.get(order.Id);
        }

        Boolean paymentStatusChanged =
            (oldOrder == null ||
             order.Payment_Status__c != oldOrder.Payment_Status__c);

        Boolean orderStatusChanged =
            (oldOrder == null ||
             order.Order_Status__c != oldOrder.Order_Status__c);

        if (Trigger.isInsert || paymentStatusChanged || orderStatusChanged) {
            relevantOrderIds.add(order.Id);
        }

        // If Payment is Pending, set Order Status to Processing
        if (order.Payment_Status__c == 'Pending' &&
            order.Order_Status__c != 'Processing') {

            ordersToUpdate.add(new AgriEdge_Order__c(
                Id = order.Id,
                Order_Status__c = 'Processing'
            ));
        }

        // If Payment Failed, set Order Status to Canceled
        if (order.Payment_Status__c == 'Failed' &&
            order.Order_Status__c != 'Canceled') {

            ordersToUpdate.add(new AgriEdge_Order__c(
                Id = order.Id,
                Order_Status__c = 'Canceled'
            ));
        }
    }

    if (!ordersToUpdate.isEmpty()) {
        update ordersToUpdate;
    }

    // Call Shipment Helper
    if (!relevantOrderIds.isEmpty()) {
        AgriEdgeOrderShipmentHelper.processOrders(relevantOrderIds);
    }

    AgriEdgeOrderTriggerHelper.isTriggerExecuted = false;
}