using './main.bicep'

param prefix = 'bastion-test'
param location = 'japaneast'
param vnetAddressPrefix = '10.0.0.0/24'
param subnetPrefix = '10.0.0.0/26'
param scaleUnits = 2
param enableIpConnect = false
param tags = {
  Environment: 'dev'
}
