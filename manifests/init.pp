class puppet_main {
  notify { 'hello from puppet main module':
  }

  include puppet_main::choria::choria
}
