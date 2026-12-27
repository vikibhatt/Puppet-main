class puppet_main::config {

  file { '/var/lib/puppet-cwd':
    ensure => directory,
    owner  => 'root',
    group  => 'root',
    mode   => '0755',
  }

}