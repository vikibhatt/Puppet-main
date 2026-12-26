class puppet_main {
  notify { 'hello from puppet main module and r10k is auto syncing code':
  }

  include puppet_main::choria::choria
}
