COMMANDS = [
    {
        command: 'System.IO.Path.GetTempPath()',
        alias: 'temp',
        funcName: 'cmd_temp_path',
        description: 'Get temporary directory path'
    },
    {
        command: 'System.IO.Path.GetRandomFileName()',
        alias: 'random-file',
        funcName: 'cmd_random_filename',
        description: 'Generate a random file name'
    },
    {
        command: 'System.IO.File.Exists("C:\\Windows\\win.ini").ToString()',
        alias: 'file-exists',
        funcName: 'cmd_file_exists',
        description: 'Check whether a file exists'
    },
    {
        command: 'System.IO.Directory.Exists("C:\\Windows\\Temp").ToString()',
        alias: 'dir-exists',
        funcName: 'cmd_directory_exists',
        description: 'Check whether a directory exists'
    },
    {
        command: 'System.IO.File.GetAttributes("C:\\Windows\\win.ini").ToString()',
        alias: 'file-attrs',
        funcName: 'cmd_file_attributes',
        description: 'Get file attributes'
    },
    {
        command: 'System.IO.File.GetLastWriteTime("C:\\Windows\\win.ini").ToString()',
        alias: 'file-mtime',
        funcName: 'cmd_file_last_write',
        description: 'Get file last modified time'
    },
    {
        command: 'System.IO.File.GetCreationTime("C:\\Windows\\win.ini").ToString()',
        alias: 'file-created',
        funcName: 'cmd_file_creation_time',
        description: 'Get file creation time'
    },
    {
        command: 'System.Environment.GetEnvironmentVariable("TEMP")',
        alias: 'env-temp',
        funcName: 'cmd_env_temp',
        description: 'TEMP environment variable'
    },
    {
        command: 'System.Environment.GetEnvironmentVariable("TMP")',
        alias: 'env-tmp',
        funcName: 'cmd_env_tmp',
        description: 'TMP environment variable'
    },
    {
        command: 'System.Environment.GetEnvironmentVariable("PATH")',
        alias: 'env-path',
        funcName: 'cmd_env_path',
        description: 'PATH environment variable'
    },
    {
        command: 'System.Environment.GetEnvironmentVariable("USERNAME")',
        alias: 'env-username',
        funcName: 'cmd_env_username',
        description: 'USERNAME environment variable'
    },
    {
        command: 'System.Environment.GetEnvironmentVariable("USERPROFILE")',
        alias: 'env-userprofile',
        funcName: 'cmd_env_userprofile',
        description: 'USERPROFILE environment variable'
    },
    {
        command: 'String.Join(",", System.Environment.GetLogicalDrives())',
        alias: 'drives',
        funcName: 'cmd_logical_drives',
        description: 'List logical drive letters'
    },
    {
        command: 'System.IO.File.WriteAllText("C:\\\\Windows\\\\Temp\\\\test.txt", "hello")',
        alias: 'write-file',
        funcName: 'cmd_write_file',
        description: 'Write text to a file'
    },
    {
        command: 'System.IO.File.AppendAllText("C:\\\\Windows\\\\Temp\\\\test.txt", "hello\\r\\n")',
        alias: 'append-file',
        funcName: 'cmd_append_file',
        description: 'Append text to an existing file'
    },
    {
        command: 'System.IO.File.WriteAllLines("C:\\\\Windows\\\\Temp\\\\test.txt", new String[] {"line1", "line2"})',
        alias: 'write-lines',
        funcName: 'cmd_write_lines',
        description: 'Write multiple lines to a file'
    },
    {
        command: 'System.IO.File.ReadAllText("C:\\\\Windows\\\\Temp\\\\test.txt")',
        alias: 'cat',
        funcName: 'cmd_read_file',
        description: 'Read entire text file'
    },
    {
        command: 'System.IO.File.Delete("C:\\\\Windows\\\\Temp\\\\test.txt")',
        alias: 'rm',
        funcName: 'cmd_delete_file',
        description: 'Delete a file'
    },
    {
        command: 'System.Environment.MachineName',
        alias: 'hostname',
        funcName: 'cmd_machine_name',
        description: 'Machine or host name'
    },
    {
        command: 'System.Environment.OSVersion',
        alias: 'uname -a',
        funcName: 'cmd_os_version',
        description: 'OS version object'
    },
    {
        command: 'System.Environment.UserName',
        alias: 'whoami',
        funcName: 'cmd_user_name',
        description: 'Active user name'
    },
    {
        command: 'System.Environment.UserDomainName',
        alias: 'domain',
        funcName: 'cmd_user_domain_name',
        description: 'User domain or host prefix'
    },
    {
        command: 'System.Environment.CurrentDirectory',
        alias: 'pwd',
        funcName: 'cmd_current_directory',
        description: 'Current process working directory'
    },
    {
        command: 'System.IO.Directory.CreateDirectory(C:)',
        alias: 'mkdir',
        funcName: 'cmd_create_directory',
        description: 'Directory creation attempt (marked not working)'
    },
    {
        command: 'System.Environment.ProcessorCount.ToString()',
        alias: 'nproc',
        funcName: 'cmd_processor_count',
        description: 'Logical processor count'
    },
    {
        command: 'System.Environment.Version.ToString()',
        alias: 'dotnet --version',
        funcName: 'cmd_runtime_version',
        description: '.NET runtime version'
    },
    {
        command: 'System.Security.Principal.WindowsIdentity.GetCurrent().Name',
        alias: 'id',
        funcName: 'cmd_windows_identity',
        description: 'Active Windows identity (marked not working)'
    },
    {
        command: 'System.Web.Hosting.HostingEnvironment.MapPath("~")',
        alias: 'approot',
        funcName: 'cmd_map_path',
        description: 'Web application root path (marked not working)'
    },
    {
        command: 'System.IO.Directory.GetCurrentDirectory()',
        alias: 'pwd -P',
        funcName: 'cmd_get_current_directory',
        description: 'Current directory via Directory API'
    },
    {
        command: 'System.Diagnostics.Process.GetCurrentProcess().Id.ToString()',
        alias: 'pid',
        funcName: 'cmd_process_id',
        description: 'Current process ID (marked not working)'
    },
    {
        command: 'System.Diagnostics.Process.GetCurrentProcess().ProcessName',
        alias: 'ps -comm',
        funcName: 'cmd_process_name',
        description: 'Current process name (marked not working)'
    },
    {
        command: 'String.Join(",", System.IO.Directory.GetFileSystemEntries("C:\\Windows\\Temp"))',
        alias: 'ls',
        funcName: 'cmd_list_entries',
        description: 'List directory entries (marked not working)'
    },
    {
        command: 'System.IO.File.Exists("C:\\Windows\\win.ini").ToString()',
        alias: 'test -f',
        funcName: 'cmd_file_exists',
        description: 'Check if file exists (marked not working)'
    },
    {
        command: 'System.IO.Directory.Exists("C:\\Windows\\Temp").ToString()',
        alias: 'test -d',
        funcName: 'cmd_dir_exists',
        description: 'Check if directory exists (marked not working)'
    },
    {
        command: 'System.Net.Dns.GetHostName()',
        alias: 'hostname -f',
        funcName: 'cmd_dns_hostname',
        description: 'Host name lookup'
    },
    {
        command: 'System.Environment.SystemDirectory',
        alias: 'sysdir',
        funcName: 'cmd_system_directory',
        description: 'System32 directory path'
    },
    {
        command: 'System.Environment.Is64BitOperatingSystem.ToString()',
        alias: 'arch-os',
        funcName: 'cmd_is_64bit_os',
        description: '64-bit OS check (marked not working)'
    },
    {
        command: 'System.Environment.Is64BitProcess.ToString()',
        alias: 'arch-proc',
        funcName: 'cmd_is_64bit_process',
        description: '64-bit process check'
    },
    {
        command: 'System.Environment.TickCount.ToString()',
        alias: 'ticks',
        funcName: 'cmd_tick_count',
        description: 'Milliseconds elapsed since boot'
    },
    {
        command: 'System.AppDomain.CurrentDomain.FriendlyName',
        alias: 'domain-name',
        funcName: 'cmd_appdomain_name',
        description: 'AppDomain friendly name'
    },
    {
        command: 'System.AppDomain.CurrentDomain.BaseDirectory',
        alias: 'basedir',
        funcName: 'cmd_appdomain_base',
        description: 'AppDomain base directory'
    },
    {
        command: 'System.Environment.NewLine.Length.ToString()',
        alias: 'eol-len',
        funcName: 'cmd_newline_length',
        description: 'Newline sequence length'
    },
    {
        command: 'System.Environment.OSVersion.Version.Major.ToString()',
        alias: 'os-major',
        funcName: 'cmd_os_major',
        description: 'Major OS version (marked not working)'
    },
    {
        command: 'System.Environment.OSVersion.Version.Minor.ToString()',
        alias: 'os-minor',
        funcName: 'cmd_os_minor',
        description: 'Minor OS version (marked not working)'
    },
    {
        command: 'System.Environment.OSVersion.Version.Build.ToString()',
        alias: 'os-build',
        funcName: 'cmd_os_build',
        description: 'OS build number (marked not working)'
    },
    {
        command: 'System.Environment.OSVersion.Platform.ToString()',
        alias: 'os-plat',
        funcName: 'cmd_os_platform',
        description: 'OS platform identifier (marked not working)'
    },
    {
        command: 'System.Environment.GetFolderPath(System.Environment.SpecialFolder.Windows)',
        alias: 'windir',
        funcName: 'cmd_folder_windows',
        description: 'Windows folder path (marked not working)'
    },
    {
        command: 'System.Environment.GetFolderPath(System.Environment.SpecialFolder.System)',
        alias: 'sysroot-sys32',
        funcName: 'cmd_folder_system',
        description: 'System folder path (marked not working)'
    },
    {
        command: 'System.Environment.GetFolderPath(System.Environment.SpecialFolder.UserProfile)',
        alias: 'home',
        funcName: 'cmd_folder_userprofile',
        description: 'User profile folder path (marked not working)'
    },
    {
        command: 'System.AppDomain.CurrentDomain.SetupInformation.ApplicationBase',
        alias: 'appbase',
        funcName: 'cmd_app_base',
        description: 'Application base path (marked not working)'
    },
    {
        command: 'System.GC.GetTotalMemory(False).ToString()',
        alias: 'mem-heap',
        funcName: 'cmd_gc_memory',
        description: 'Managed heap memory in bytes'
    },
    {
        command: 'System.Environment.CommandLine',
        alias: 'cmdline',
        funcName: 'cmd_command_line',
        description: 'Full process command line'
    },
    {
        command: 'System.Environment.WorkingSet.ToString()',
        alias: 'rss',
        funcName: 'cmd_working_set',
        description: 'Physical memory mapped to process in bytes'
    },
    {
        command: 'System.GC.MaxGeneration.ToString()',
        alias: 'gc-gen',
        funcName: 'cmd_gc_max_gen',
        description: 'Highest garbage collection generation'
    },
    {
        command: 'System.AppDomain.CurrentDomain.Id.ToString()',
        alias: 'domain-id',
        funcName: 'cmd_appdomain_id',
        description: 'Current AppDomain ID'
    },
    {
        command: 'System.AppDomain.CurrentDomain.IsDefaultAppDomain().ToString()',
        alias: 'is-default-domain',
        funcName: 'cmd_is_default_appdomain',
        description: 'Default AppDomain check (marked not working)'
    },
    {
        command: 'System.Environment.StackTrace',
        alias: 'backtrace',
        funcName: 'cmd_stack_trace',
        description: 'Current call stack trace'
    },
    {
        command: 'System.Environment.SystemPageSize.ToString()',
        alias: 'pagesize',
        funcName: 'cmd_page_size',
        description: 'OS memory page size in bytes'
    },
    {
        command: 'System.Threading.Thread.CurrentThread.ManagedThreadId.ToString()',
        alias: 'tid',
        funcName: 'cmd_thread_id',
        description: 'Current managed thread ID (marked not working)'
    },
    {
        command: 'System.Threading.Thread.CurrentThread.CurrentCulture.Name',
        alias: 'locale',
        funcName: 'cmd_culture_name',
        description: 'Current thread culture name (marked not working)'
    },
    {
        command: 'System.Globalization.CultureInfo.CurrentCulture.EnglishName',
        alias: 'lang',
        funcName: 'cmd_culture_english',
        description: 'Current culture English name (marked not working)'
    },
    {
        command: 'System.Text.Encoding.Default.WebName',
        alias: 'charset',
        funcName: 'cmd_encoding_webname',
        description: 'Default encoding web name'
    },
    {
        command: 'System.Net.Dns.GetHostEntry(System.Environment.MachineName).HostName',
        alias: 'fqdn',
        funcName: 'cmd_dns_host_entry',
        description: 'Resolved host name via DNS entry'
    },
    {
        command: 'System.Environment.GetEnvironmentVariables().Count.ToString()',
        alias: 'env-count',
        funcName: 'cmd_env_vars',
        description: 'Count of environment variables'
    },
    {
        command: 'System.Environment.OSVersion.VersionString',
        alias: 'os-verstr',
        funcName: 'cmd_os_version_str',
        description: 'OS version string'
    },
    {
        command: 'System.Environment.UserInteractive.ToString()',
        alias: 'interactive',
        funcName: 'cmd_user_interactive',
        description: 'Interactive session status'
    },
    {
        command: 'System.Environment.CurrentManagedThreadId.ToString()',
        alias: 'tid2',
        funcName: 'cmd_current_managed_thread_id',
        description: 'Current managed thread ID via Environment'
    },
    {
        command: 'System.Environment.HasShutdownStarted.ToString()',
        alias: 'shutdown-started',
        funcName: 'cmd_shutdown_started',
        description: 'Whether CLR shutdown has started'
    }, 
    {
        command: 'System.Environment.CurrentDirectory.Length.ToString()',
        alias: 'pwd-len',
        funcName: 'cmd_current_directory_length',
        description: 'Length of current working directory path'
    },
    {
        command: 'System.Environment.MachineName.Length.ToString()',
        alias: 'hostname-len',
        funcName: 'cmd_machine_name_length',
        description: 'Machine name length'
    },
    {
        command: 'System.Environment.UserName.Length.ToString()',
        alias: 'username-len',
        funcName: 'cmd_user_name_length',
        description: 'User name length'
    },
    {
        command: 'System.Environment.Version.Major.ToString()',
        alias: 'clr-major',
        funcName: 'cmd_runtime_major',
        description: '.NET/CLR major version'
    },
    {
        command: 'System.Environment.Version.Minor.ToString()',
        alias: 'clr-minor',
        funcName: 'cmd_runtime_minor',
        description: '.NET/CLR minor version'
    },
    {
        command: 'System.Environment.Version.Build.ToString()',
        alias: 'clr-build',
        funcName: 'cmd_runtime_build',
        description: '.NET/CLR build version'
    },
    {
        command: 'System.Environment.Version.Revision.ToString()',
        alias: 'clr-revision',
        funcName: 'cmd_runtime_revision',
        description: '.NET/CLR revision'
    },
    {
        command: 'System.DateTime.Now.ToString()',
        alias: 'date',
        funcName: 'cmd_datetime_now',
        description: 'Current local date and time'
    },
    {
        command: 'System.DateTime.UtcNow.ToString()',
        alias: 'date-utc',
        funcName: 'cmd_datetime_utc',
        description: 'Current UTC date and time'
    },
    {
        command: 'System.DateTime.Today.ToString()',
        alias: 'today',
        funcName: 'cmd_date_today',
        description: 'Current local date'
    },
    {
        command: 'System.TimeZoneInfo.Local.DisplayName',
        alias: 'timezone',
        funcName: 'cmd_timezone',
        description: 'Local system time zone'
    },
    {
        command: 'System.TimeZoneInfo.Local.Id',
        alias: 'timezone-id',
        funcName: 'cmd_timezone_id',
        description: 'Local system time zone identifier'
    },
    {
        command: 'System.GC.CollectionCount(0).ToString()',
        alias: 'gc0',
        funcName: 'cmd_gc_collection_0',
        description: 'Generation 0 garbage collection count'
    },
    {
        command: 'System.GC.CollectionCount(1).ToString()',
        alias: 'gc1',
        funcName: 'cmd_gc_collection_1',
        description: 'Generation 1 garbage collection count'
    },
    {
        command: 'System.GC.CollectionCount(2).ToString()',
        alias: 'gc2',
        funcName: 'cmd_gc_collection_2',
        description: 'Generation 2 garbage collection count'
    },
    {
        command: 'System.AppDomain.CurrentDomain.RelativeSearchPath',
        alias: 'private-bin',
        funcName: 'cmd_relative_search_path',
        description: 'AppDomain private assembly search path'
    },
    {
        command: 'System.AppDomain.CurrentDomain.ShadowCopyFiles.ToString()',
        alias: 'shadow-copy',
        funcName: 'cmd_shadow_copy',
        description: 'Whether AppDomain shadow-copying is enabled'
    },
    {
        command: 'System.IO.Path.GetTempPath()',
        alias: 'temp',
        funcName: 'cmd_temp_path',
        description: 'Temporary directory path'
    },
    {
        command: 'System.IO.Path.DirectorySeparatorChar.ToString()',
        alias: 'path-sep',
        funcName: 'cmd_path_separator',
        description: 'Directory separator character'
    },
    {
        command: 'System.IO.Path.PathSeparator.ToString()',
        alias: 'path-list-sep',
        funcName: 'cmd_path_list_separator',
        description: 'PATH environment-variable separator character'
    },
    {
        command: 'System.Text.Encoding.Default.EncodingName',
        alias: 'encoding',
        funcName: 'cmd_encoding_name',
        description: 'Default system text encoding'
    },
    {
        command: 'System.Text.Encoding.Default.CodePage.ToString()',
        alias: 'codepage',
        funcName: 'cmd_encoding_codepage',
        description: 'Default encoding code page'
    },
    {
        alias: "exit",
        command: "exit",
        description: "Return to target selection"
    }
]