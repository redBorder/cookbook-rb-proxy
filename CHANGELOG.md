cookbook-rb-proxy CHANGELOG
===============

## 7.7.3

  - Miguel Negrón
    - [ef2d6a9] Merge pull request #138 from redBorder/improvement/#28026_cookbook_sbom_deps
  - manegron
    - [170b906] Add the cookbook dependencies and the installed packages to the SBOM

## 7.7.2

  - Miguel Negrón
    - [a18383d] Merge pull request #137 from redBorder/improvement/#28023_actions_node24
  - manegron
    - [ec9795a] Update the pinned actions to their Node 24 versions

## 7.7.1

  - Miguel Negrón
    - [72f9780] Merge pull request #133 from redBorder/improvement/#27985_pin_ci_tools
  - manegron
    - [65727b5] Pin the CI tools and restrict the workflow token

## 7.7.0

  - Miguel Negrón
    - [023f156] Merge pull request #132 from redBorder/improvement/#27955_sudoers_monitor
  - manegron
    - [be3271c] Remove the sudoers entries of redborder-monitor

## 7.6.1

  - Miguel Negrón
    - [9ef258d] Merge pull request #131 from redBorder/feature/sbom
  - manegron
    - [9ef258d] Generate the SBOM and the vulnerability report of each release

## 7.6.0

  - Juan Soto
    - [7251004] Configure redborder-syslog2kafka and keep rsyslog local when it is enabled
    - [3fe74a9] Add redborder-syslog2kafka service

## 7.5.0

  - manegron
    - [3a1432c] Add engine_group

## 7.4.0

  - Miguel Negrón
    - [e54cc6a] Merge pull request #129 from redBorder/improvement/#27550_add_redborder_logo_to_motd
  - manegron
    - [e54cc6a] Merge pull request #129 from redBorder/improvement/#27550_add_redborder_logo_to_motd
    - [2c36a6a] Add redborder logo and docs link to motd

## 7.3.0

  - Miguel Negrón
    - [f0c8795] Merge pull request #127 from redBorder/rework_scanner_module
  - manegron
    - [f0c8795] Merge pull request #127 from redBorder/rework_scanner_module
    - [4903bee] New scanner

## 7.2.0

  - José Jiménez
    - [975c013] Replace logstash with redborder-vortex

## 7.1.0

  - Miguel Negrón
    - [57acd3a] Merge pull request #125 from redBorder/improvement/#27281_redborder_nmsp
  - manegron
    - [57acd3a] Merge pull request #125 from redBorder/improvement/#27281_redborder_nmsp
    - [b19e1ce] Configure nmsp keys different for proxy and manager
    - [2b08a4f] Dont configure nmsp keys in add action in proxy
    - [981e4f3] Adapt how we pass sensors flow to nmsp service

## 7.0.0

  - Miguel Negrón
    - [437a4de] Merge pull request #122 from redBorder/improvement/#27292_migrate_to_cinc
  - manegron
    - [437a4de] Merge pull request #122 from redBorder/improvement/#27292_migrate_to_cinc
    - [4e40c25] Migrate to cinc

## 6.2.0

  - Miguel Negrón
    - [201276e] Merge pull request #116 from redBorder/feature/#26715_make_backup_policy_compatible_with_proxies
  - manegron
    - [201276e] Merge pull request #116 from redBorder/feature/#26715_make_backup_policy_compatible_with_proxies
    - [80babd0] Merge remote-tracking branch 'origin/development' into feature/#26715_make_backup_policy_compatible_with_proxies
  - Juan Soto
    - [1efbea0] Merge remote-tracking branch 'origin/development' into feature/#26715_make_backup_policy_compatible_with_proxies
    - [6026549] Register the satellite device_shell command on proxies
    - [9cf6cc8] Keep rbcli service toggles when rewriting services.json on proxies
    - [c472bbc] Configure vsftpd, SELinux, firewall and satellite FTP commands from the proxy ftp service
    - [8291c94] Add ftp proxy service mapped to vsftpd, disabled by default

## 6.1.0

  - Miguel Negrón
    - [ef5f099] Merge pull request #121 from redBorder/improvement/#157_do_not_use_a_standard_auth_token
  - manegron
    - [ef5f099] Merge pull request #121 from redBorder/improvement/#157_do_not_use_a_standard_auth_token
    - [1355fb4] Merge branch 'development' into improvement/#157_do_not_use_a_standard_auth_token
  - Juan Soto
    - [fa0dee1] Merge branch 'master' into improvement/#157_do_not_use_a_standard_auth_token
    - [b471396] Read the hub registration token from the rBglobal data bag
    - [7188635] Pass the hub registration token from the passwords data bag to rbsat_config

## 6.0.0

  - manegron
    - [9fe724e] Update workflow
    - [53764ce] Merge pull request #120 from redBorder/add_netflow2kafka_and_sflow2kafka
    - [a80e058] Update attributes
    - [6f69e9c] Remove pmacctd and f2k and add sflow2kafka and netflow2kafka
  - Miguel Negrón
    - [53764ce] Merge pull request #120 from redBorder/add_netflow2kafka_and_sflow2kafka

## 5.2.0

  - nilsver
    - [1a0793e] Replace rb-exporter with rb-flow-agent
    - [0ecd13f] Require cookbook-rb-flow-agent
    - [350c449] Remove logstash split traffic setting
    - [f569e5c] remove require

## 5.1.0

  - Miguel Negrón
    - [4bb87f2] Merge pull request #117 from redBorder/improvement/#26867_reduce_chef_server_queries
  - manegron
    - [4bb87f2] Merge pull request #117 from redBorder/improvement/#26867_reduce_chef_server_queries
    - [659bde1] Reduce chef server queries

## 5.0.3

  - Miguel Negrón
    - [047e1b0] Merge pull request #115 from redBorder/improvement/#26794_disable_clamd_by_defaul
  - manegron
    - [047e1b0] Merge pull request #115 from redBorder/improvement/#26794_disable_clamd_by_defaul
    - [3c085b0] Disable clamav by default

## 5.0.2

  - manegron
    - [b365312] Increase max limit mem for redborder-monitor

## 5.0.1

  - manegron
    - [b5231d6] Upload cookbook only if opscode-erchef is active

## 5.0.0

  - José Jiménez
    - [27b912c] Add trap nodes

## 4.7.0

  - vimesa
    - [a7867db] Add redborder-satellite settings

## 4.6.0

  - Nils
    - [ae35908] make exsi sensors work with redborder-monitor in proxy
    - [0788797] implement govmomi 
    - [5f3aa52] add vmware nodes to proxy

## 4.5.1

  - aguzman
    - [3273810] fix(prepare_system,configure): use dedicated key for vault sensor proxy mapping
    - [5b53603] bugfix(addinfo) vault sensor proxy info

## 4.5.0

  - manegron
    - [8cc3e64] Solve services.json not being updated and clean repeated line in attributes/default.rb

## 4.4.0

  - Miguel Negrón
    - [4659342] Merge pull request #103 from redBorder/feature/#25576_net_tools_for_proxy
  - manegron
    - [4659342] Merge pull request #103 from redBorder/feature/#25576_net_tools_for_proxy
    - [cb1288d] Add redborder-net-tools to attributes
    - [8a1f14f] Change cookbook net tools name
    - [d9960b1] Add webui url
    - [a555092] Rename net tools
    - [a6d09c2] First version rb-proxy-net-tools
  - david vhk
    - [973f273] Merge branch 'master' into development
  - David Vanhoucke
    - [b68989e] bump version
  - Jose Jimenez
    - [d6f5437] add http_agent nodes (#101)
    - [bcfc256] Merge pull request #98 from redBorder/improvement/#23621_update_net-snmp_fork_and_reinstale_kafka_trap_output
  - Pablo Pérez
    - [692d8db] Release 4.2.0
  - José Jiménez
    - [6c3e248] Delete semodule_snmp_kafka
    - [d746f57] Delete config about selinux
    - [129e732] Add config to allow snmp connection
    - [9bace87] Rename service to snmptrapd
    - [9f9c684] Delete calls to cookbook-rb-net-snmp
    - [3e010d3] feat: Add attributes to confg. rb-net-snmp

## 4.3.0

  - Jose Jimenez
    - [d6f5437] add http_agent nodes (#101)
    - [129e732] Add config to allow snmp connection
    - [9bace87] Rename service to snmptrapd
    - [9f9c684] Delete calls to cookbook-rb-net-snmp
    - [3e010d3] feat: Add attributes to confg. rb-net-snmp

## 4.2.0

  - Jose Jimenez
    - [9bace87] Rename and enable service to snmptrapd 

## 4.1.14

  - manegron
    - [747c61b] Update log level

## 4.1.13

  - manegron
    - [e46d145] add rescue

## 4.1.12

  - manegron
    - [23d6cc0] Add rescue

## 4.1.11

  - Miguel Negron
    - [0014b26] We dont need to know the namespaces in the proxy (#92)

## 4.1.10

  - Miguel Negron
    - [4e2e359] Add snmp, redfish and ipmi sensors (#90)

## 4.1.9

    - [1647630] Modify redborder-monitor configure

## 4.1.8

  - ljblancoredborder
    - [8abdcab] fix passing params to new resource for proxy to cookbook monitor
    - [ec30d64] adaptation of get_nodes function, explaining current data strcuture
    - [12766df] adding alternative funtion for monitor
    - [6140d36] retrieving monitor categories from node info instead of role info

## 4.1.7

  - jnavarrorb
    - [f85706b] Remove executable permissions on non-executable files

## 4.1.6

  - nilsver
    - [c6f4050] optimise scanner

## 4.1.5

  - nilsver
    - [b27a4f7] update cdomain to point correctly (#80)

## 4.1.4

  - nilsver
    - [306570c] remove flush cache

## 4.1.3

  - Juan Soto
    - [133047f] Get flow sensors
    - [70a85d7] Send flow sensors to firewall cookbook
    - [6372c75] Define flow sensors in the proxies

## 4.1.2

  - Pablo Pérez
    - [80ce285] Don't use new methods - use existing methods
    - [04f160b] Vault sensor info to open the 514 port in rb-firewall

## 4.1.1

  - jnavarrorb
    - [5bb11bc] Fix empty string

## 4.1.0

  - nilsver
    - [c5eeda1] add check for file
    - [b670e2e] add cdomain to nodes
    - [ce0ba40] fix bug when registering with domain name (#66)
    - [a4a0af5] fix rbcli service command

## 4.0.1

  - nilsver
    - [a4a0af5] fix rbcli service command

## 4.0.0

  - Miguel Negrón
    - [2f89e2b] clean code
    - [8d519ce] Move sensor_id and roles configuration to common
    - [e45eebe] add missing sensor_id and role.json files

## 3.3.0

  - nilsver
    - [5ffe6d7] add firewall cookbook

## 3.2.1

  - JuanSheba
    - [01ff98d] Add config to create the file with the template
    - [84462e7] Create template

## 3.2.0

  - Miguel Negrón
    - [7596b1e] Merge pull request #57 from redBorder/bugfix/#18169_rename_pmacctd_to_sfacctd_service

## 3.1.0

  - manegron
    - [744362b] Update attributes

## 3.0.0

  - Miguel Negrón
    - [9a6edd4] Merge pull request #54 from redBorder/improvement/#18961_service_list_without_chef

## 2.1.0

  - Miguel Negrón
    - [fabdc17] Merge pull request #50 from redBorder/bugfix/#18863_license_in_settings

## 2.0.0

  - Miguel Negron
    - [6e7bc6a] Add sudoers config

## 1.0.1

  - Miguel Negrón
    - [7205709] Add pre and postun to clean the cookbook

## 1.0.0

  - Miguel Negrón
    - [64e7db8] Merge pull request #47 from redBorder/bugfix/18716_remove_sync_address_from_hosts_file
    - [2a15362] Merge pull request #43 from redBorder/development
    - [b271475] Merge pull request #42 from redBorder/development
    - [c939764] Merge pull request #36 from redBorder/development
    - [a88941c] Merge pull request #33 from redBorder/development
    - [91f880b] Improvement/fix lint (#32)
    - [6917897] Merge pull request #31 from redBorder/development
    - [569bdd3] Merge pull request #30 from redBorder/bugfix/#15141_remove_geoip_from_service_list
  - Miguel Negrón
    - [64e7db8] Merge pull request #47 from redBorder/bugfix/18716_remove_sync_address_from_hosts_file
    - [08d7c8e] Simplify code
    - [2a15362] Merge pull request #43 from redBorder/development
    - [b271475] Merge pull request #42 from redBorder/development
    - [c939764] Merge pull request #36 from redBorder/development
    - [a88941c] Merge pull request #33 from redBorder/development
    - [91f880b] Improvement/fix lint (#32)
    - [6917897] Merge pull request #31 from redBorder/development
    - [208cb02] Bump version
    - [569bdd3] Merge pull request #30 from redBorder/bugfix/#15141_remove_geoip_from_service_list
  - nilsver
    - [cf63684] fix lint
    - [20f4348] fix duplication bug
    - [7a174c5] fix lint
    - [f1d532e] update hosts file
    - [b329547] Release 0.4.0
    - [c1cdf71] Release 0.4.0
    - [1e3bb37] Merge pull request #39 from redBorder/feature/18019_add_chronyd_cookbook
    - [cc8b9a6] update format
    - [d7bf449] update hosts file
    - [e1272bb] add check for monitor configuration pipelines
    - [6185bfa] fix logstash not running when pipelines empty
    - [08f57da] fix logstash not running when pipelines empty
    - [bbb37f7] disable freeradius
    - [ec5d379] update configure.rb
    - [c35b312] logstash should not be running when there are no pipelines
  - JuanSheba
    - [630cc1d] Release 0.6.0
    - [45c4856] Release 0.3.0
    - [b80305e] Release 0.2.5
  - Juan Soto
    - [2629e25] Merge pull request #46 from redBorder/feature/#18681_split_traffic_with_logstash
    - [c521a5f] Update CHANGELOG.md
    - [7338e9b] Update CHANGELOG.md
    - [48f3636] Update CHANGELOG.md
    - [ad927c6] Merge pull request #34 from redBorder/bugfix/17238_logstash_not_running_when_no_pipelines
    - [5e2004d] Merge pull request #37 from redBorder/feature/add_clamav
    - [9eeef01] Merge pull request #35 from redBorder/bugfix/17578_disable_freeradius
  - David Vanhoucke
    - [7dadc5e] use descrfptive name
    - [964e8d0] remove blank line
    - [a686df0] add method to activate the split of the traffic through logstash
  - JPeraltaNic
    - [1effbed] Merge pull request #45 from redBorder/development
    - [546fc0d] Release 0.5.1
    - [3df81bb] Merge pull request #44 from redBorder/bugfix/18586_no_sensors_in_proxy
    - [20616f2] Merge branch 'master' into bugfix/18586_no_sensors_in_proxy
    - [acd32dc] Merge pull request #41 from redBorder/feature/18393_update_hosts_file
    - [982e2b0] Merge branch 'master' into feature/18393_update_hosts_file
    - [4a64c6d] Update CHANGELOG.md
  - Daniel Castro
    - [8645664] get rid of unnecesary attributes
    - [22fb6a9] fix chef node attribute
    - [c3c2fd3] 18586 send node info to redborder-monitor
    - [794a4a6] Release 0.5.0
    - [b85f706] Release 0.4.1 ammend
    - [26855b5] Release 0.4.1
    - [2d14d08] Merge pull request #40 from redBorder/feature/#16519_enable_ale_if_sensors
  - Miguel Álvarez
    - [8a7c051] Update configure.rb
    - [4cfaf41] Update default.rb
    - [49a3825] Update configure.rb
    - [2cd3e11] Update default.rb
  - Miguel Alvarez
    - [2daff03] Add chronyd cookbook
    - [56ef242] Add chronyd cookbook
    - [3f38047] Add clamAV
  - Luis Blanco
    - [cb38a36] disable service ale by default
    - [bbaff20] action based on if there is any ale sensor
    - [2bda259] Merge pull request #38 from redBorder/development
    - [e02fe7a] remove from the service list. Not remove, always add in configuration
  - vimesa
    - [8f950d5] Release 0.2.4
  - Miguel Negrón
    - [208cb02] Bump version

## 0.6.0

  - David Vanhoucke
    - [7dadc5e] use descrfptive name
    - [964e8d0] remove blank line
    - [a686df0] add method to activate the split of the traffic through logstash

## 0.5.1

  - Daniel Castro
    - [8645664] get rid of unnecesary attributes
    - [c3c2fd3] send node info to redborder-monitor

## 0.5.0

  - nilsver
    - [cc8b9a6] update format
    - [d7bf449] update hosts file
  - Luis Blanco
    - [cb38a36] disable service ale by default
    - [bbaff20] action based on if there is any ale sensor

## 0.4.0

  - Miguel Alvarez
    - [56ef242] Add chronyd cookbook

## 0.3.0

  - nilsver
    - [e1272bb] add check for monitor configuration pipelines
    - [6185bfa], [08f57da] fix logstash not running when pipelines empty
    - [ec5d379] update configure.rb
    - [c35b312] logstash should not be running when there are no pipelines
  - Miguel Alvarez
    - [2be5b59] Fix configure clamscan
    - [2e0b86b] Add clamav

## 0.2.5

  - nilsver
    - [bbb37f7] disable freeradius

## 0.2.4

  - Miguel Negrón
    - [91f880b] Improvement/fix lint (#32)

## 0.2.3

  - Luis Blanco
    - [e02fe7a] remove from the service list. Not remove, always add in configuration

## 0.2.2

  - David Vanhoucke
    - [28ae7e2] add temporary variables in node.run_state
  - Miguel Negrón
    - [3e930e8] Update README.md
    - [c7e880b] Update rpm.yml

## 0.2.1

  - Miguel Negrón
    - [a72760b] Update metadata.rb
    - [76d035a] Add full kernel release info in motd
  - David Vanhoucke
    - [6484209] change rb-exporter service name

## 0.2.0

  - Miguel Negrón
    - [1b3f547] Add configure common cookbook call (#23)

## 0.1.6

  - Miguel Álvarez
    - [fe69f8f] Update memory_services.rb
    - [86466b0] Update prepare_system.rb
    - [47c06c8] Clean comments
    - [48fe519] Update prepare_system.rb
    - [8d08754] Update default.rb

## 0.1.5

  - David Vanhoucke
    - [b5de2fb] add rb_exporter service in redborder proxy

## 0.0.1
- [Miguel Negrón] - Initial release of proxy
