class puppet_main::choria {
  if $facts['kernel'] == 'Windows' {
    $msi_path = 'C:/ProgramData/choria/choria.msi'

    exec { 'download-choria-msi':
      command   => 'C:/Windows/System32/WindowsPowerShell/v1.0/powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; $ErrorActionPreference = \'Stop\'; $ProgressPreference = \'SilentlyContinue\'; New-Item -ItemType Directory -Force -Path \'C:\ProgramData\choria\' | Out-Null; Invoke-WebRequest -UseBasicParsing -Uri \'https://github.com/choria-io/go-choria/releases/download/v0.25.1/Choria-0.25.1.msi\' -OutFile \'C:\ProgramData\choria\choria.msi\'"',
      creates   => $msi_path,
      logoutput => on_failure,
    }

    class { 'choria':
      manage_package      => true,
      manage_service      => true,
      manage_package_repo => false,
      package_source      => $msi_path,
      server              => true,
      require             => Exec['download-choria-msi'],
    }
  } else {
    class { 'choria':
      manage_package_repo => true,
      server              => true,
    }
  }

  if $trusted['certname'] == 'puppet' {
    class { 'choria::broker':
      network_broker => true,
    }
  }
}