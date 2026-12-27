class puppet_main::choria {
  if $facts['kernel'] == 'Windows' {
    file { ['C:/Program Files/choria', 'C:/Program Files/choria/bin']:
      ensure => directory,
    }

    File['C:/Program Files/choria'] -> File['C:/Program Files/choria/bin'] -> Class['choria']
  }

  class { 'choria':
    manage_package_repo => $facts['kernel'] == 'Linux',
    server              => true,
  }

  if $trusted['certname'] == 'puppet' {
    class { 'choria::broker':
      network_broker => true,
    }
  }
}