@description('Azure リージョン')
param location string = resourceGroup().location

@description('リソース命名プレフィックス')
param prefix string

@description('VNet アドレス空間')
param vnetAddressPrefix string = '10.0.0.0/24'

@description('AzureBastionSubnet のアドレスプレフィックス（/26 以上必須）')
param subnetPrefix string = '10.0.0.0/26'

@description('スループット容量単位（2〜50）')
@minValue(2)
@maxValue(50)
param scaleUnits int = 2

@description('IP アドレス指定で接続する IP-based connection を有効にするか')
param enableIpConnect bool = false

@description('リソースに付与するタグ')
param tags object = {}

var vnetName = '${prefix}-vnet'
var pipName = '${prefix}-pip'
var bastionName = '${prefix}-bastion'

resource vnet 'Microsoft.Network/virtualNetworks@2024-05-01' = {
  name: vnetName
  location: location
  tags: tags
  properties: {
    addressSpace: {
      addressPrefixes: [vnetAddressPrefix]
    }
    subnets: [
      {
        name: 'AzureBastionSubnet'
        properties: {
          addressPrefix: subnetPrefix
        }
      }
    ]
  }
}

resource pip 'Microsoft.Network/publicIPAddresses@2024-05-01' = {
  name: pipName
  location: location
  tags: tags
  sku: {
    name: 'Standard'
  }
  properties: {
    publicIPAllocationMethod: 'Static'
  }
}

resource bastion 'Microsoft.Network/bastionHosts@2024-05-01' = {
  name: bastionName
  location: location
  tags: tags
  sku: {
    name: 'Standard'
  }
  properties: {
    scaleUnits: scaleUnits
    enableTunneling: true
    enableIpConnect: enableIpConnect
    ipConfigurations: [
      {
        name: 'ipconfig1'
        properties: {
          publicIPAddress: {
            id: pip.id
          }
          subnet: {
            id: '${vnet.id}/subnets/AzureBastionSubnet'
          }
        }
      }
    ]
  }
}

output bastionName string = bastion.name
output publicIpAddress string = pip.properties.ipAddress
