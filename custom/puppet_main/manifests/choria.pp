class puppet_main::choria {
  class { 'choria':
    manage_package_repo => true,
    server              => true,
  }

  if $trusted['certname'] == 'puppet' {
    class { 'choria::broker':
      network_broker => true,
    }
  }

  if $trusted['certname'] == 'mavrik.localdomain' {
    class { 'choria::broker':
      network_broker => true,
    }
  }
}