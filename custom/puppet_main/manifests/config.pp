class puppet_main::working_dir {

  file { '/var/lib/puppet-cwd':
    ensure => directory,
    owner  => 'root',
    group  => 'root',
    mode   => '0755',
  }

}