class puppet_main::choria::choria {
  if $facts['networking']['hostname'] == 'puppet' {
    class { 'choria':
      manage_package_repo => true,
      server              => true,
    }

    class { 'choria::broker':
      network_broker => true,
    }
  } else {
    class { 'choria':
      manage_package_repo => true,
      server              => true,
    }
  }
}
