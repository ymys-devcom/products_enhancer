if (modalClearQueue.hidden) { return }

isLoading.setValue(true);
const maxDate = radioClearOption.value == "All" ? "" : moment().subtract(30, 'days').format('YYYY-MM-DD');
const checkedStatuses = checkGroupStatuses.value;

queryClearQueue.trigger({
  additionalScope: {
    minDate: "" /*null*/,
    maxDate: maxDate,
    statusFilter: checkedStatuses
  },
  onSuccess: function(data) {
    setTimeout(() => {
      // allow backend queries to process before refreshing
      isLoading.setValue(false);
      utils.showNotification({title: "Queue Cleared", notificationType: "success"});
      modalClearQueue.hide();
      queryEnhancerQueue.trigger();
    }, 3000); 
  },
  onFailure: function(error) {
    isLoading.setValue(false);
    utils.showNotification({title: "Clear Queue in Progress", description: "The queue clear started and may take a few minutes. Please refresh the list later to check the progress.", notificationType: "info", duration: 10}); 
    modalClearQueue.hide();
    console.log(error);
  } 

});
