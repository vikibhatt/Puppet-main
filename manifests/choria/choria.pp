node 'puppet' {
  class { 'choria':
    manage_package_repo => true,
    server              => true,
  }

  class { 'choria::broker':
    network_broker => true,
  }
}

node 'mavrik.localdomain' {
  class { 'choria':
    manage_package_repo => true,
    server              => true,
  }
}
