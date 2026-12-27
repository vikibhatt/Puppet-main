class puppet_main {
  notify { 'r10k_sync':
    message => "r10k is syncing whenever new changes happens",
  }
  include puppet_main::choria
  include mcollective_agent_shell
  if $facts['kernel'] == 'Linux' {
    include puppet_main::config
  }
}