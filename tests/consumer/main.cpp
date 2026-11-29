#include <dashboard/dashboard_data_model.h>

int main()
{
    DashboardDataModel model;
    return model.count() == 0 ? 0 : 1;
}
