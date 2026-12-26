class puppet_main {
  notify { 'hello from puppet main module and r10k sync is working':
  }

  include puppet_main::choria::choria
}
