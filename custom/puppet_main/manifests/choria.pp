class puppet_main::choria {
  class { 'choria':
    server => true,
  }

  if $trusted['certname'] == 'puppet' {
    class { 'choria::broker':
      network_broker => true,
    }
  }
}