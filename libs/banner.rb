module Banner
  def self.show(targets)
    puts <<~BANNER

      \e[32m╔══════════════════════════════════════╗
      ║          NEMESIIS SCANNER            ║
      ║          CVE-2026-142748             ║
      ║       IIS / ASP.NET Assessment       ║
      ╚══════════════════════════════════════╝\e[0m

      [!] FOR AUTHORIZED TESTING ONLY

      [*] Created by : @thejolotoproject
      [*] Targets    : #{targets.length}
      [*] Status     : Initializing...
      [*] Mode       : Exposure Detection
      [*] Interface  : Interactive Shell Emulator

    BANNER
  end
end