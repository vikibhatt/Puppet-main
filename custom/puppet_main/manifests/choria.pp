class puppet_main::choria {
  if $facts['kernel'] == 'Windows' {
    $msi_path = 'C:/ProgramData/choria/choria.msi'

    exec { 'download-choria-msi':
      command => "C:/Windows/System32/WindowsPowerShell/v1.0/powershell.exe -NoProfile -ExecutionPolicy Bypass -Command \"\$ErrorActionPreference = 'Stop'; \$ProgressPreference = 'SilentlyContinue'; New-Item -ItemType Directory -Force -Path 'C:\\ProgramData\\choria' | Out-Null; \$release = Invoke-RestMethod 'https://api.github.com/repos/choria-io/go-choria/releases/latest'; \$asset = \$release.assets | Where-Object { \$_.name -match '(?i)(amd64|x64|x86_64).*\\.msi$' } | Select-Object -First 1; if (-not \$asset) { throw 'No x64 Choria MSI found in the latest release' }; Invoke-WebRequest -Uri \$asset.browser_download_url -OutFile 'C:\\ProgramData\\choria\\choria.msi'\"",
      creates => $msi_path,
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