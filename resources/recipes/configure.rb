# Cookbook:: proxy
# Recipe:: configure
# Copyright:: 2024, redborder
# License:: Affero General Public License, Version 3

# Services configuration

proxy_services = proxy_services()

rb_common_config 'Configure common' do
  sensor_role 'proxy-sensor'
  action :configure
end

rb_selinux_config 'Configure Selinux' do
  if shell_out('getenforce').stdout.chomp == 'Disabled'
    action :remove
  else
    action :add
  end
end

rb_firewall_config 'Configure Firewall' do
  flow_sensor_in_proxy_nodes node.run_state['sensors_info_all']['flow-sensor']
  vault_sensor_in_proxy_nodes node.run_state['vault_sensor_in_proxy_nodes']
  proxy_services proxy_services
  if proxy_services['firewall']
    action :add
  else
    action :remove
  end
end

# Config-backup transfer target for redborder-webui's BackupPolicy
# (transfer_method 'ftp'/'sftp') when the device sits behind this proxy: the
# device pushes its config here, and redborder-webui manages the ephemeral
# accounts and reads the file back through redborder-satellite (see
# rbsat_config's ftp_backup below). FTP ports are opened by rb_firewall_config
# above, from proxy_services['ftp'].
vsftpd_config 'Configure FTP backup transfer' do
  action(proxy_services['ftp'] ? :add_ftp : :remove_ftp)
end

# Must run after vsftpd_config above, which creates ftp_upload_dir/incoming
# for restorecon.
rb_selinux_config 'Configure FTP SELinux labeling' do
  action(proxy_services['ftp'] ? :add_ftp : :remove_ftp)
  not_if { shell_out('getenforce').stdout.chomp == 'Disabled' }
end

zookeeper_config 'Configure Zookeeper' do
  port node['zookeeper']['port']
  memory node['redborder']['memory_services']['zookeeper']['memory']
  hosts [node.name]
  if proxy_services['zookeeper']
    action [:add]
  else
    action [:remove]
  end
end

kafka_config 'Configure Kafka' do
  memory node['redborder']['memory_services']['kafka']['memory']
  # maxsize node['redborder']['manager']['hd_services_current']['kafka']
  managers_list [node.name]
  zk_hosts node['redborder']['zookeeper']['zk_hosts']
  host_index node['redborder']['kafka']['host_index']
  if proxy_services['kafka']
    action [:add]
  else
    action [:remove]
  end
end

geoip_config 'Configure GeoIP' do
  user_id node['redborder']['geoip_user']
  license_key node['redborder']['geoip_key']
  action :add
end

snmp_config 'Configure snmp' do
  hostname node['hostname']
  cdomain node['redborder']['cdomain']
  trap_sensors node.run_state['proxy_trap_nodes']
  if proxy_services['snmp']
    action :add
  else
    action :remove
  end
end

rbmonitor_config 'Configure redborder-monitor' do
  name node['hostname']
  proxy_flow_nodes node.run_state['proxy_flow_nodes']
  proxy_device_nodes node.run_state['proxy_device_nodes']
  proxy_snmp_nodes node.run_state['proxy_snmp_nodes']
  proxy_redfish_nodes node.run_state['proxy_redfish_nodes']
  proxy_ipmi_nodes node.run_state['proxy_ipmi_nodes']
  proxy_vmware_exsi_nodes node.run_state['proxy_vmware_exsi_nodes']
  proxy_vmware_exsi_vm_nodes node.run_state['proxy_vmware_exsi_vm_nodes']
  proxy_http_agent_nodes node.run_state['proxy_http_agent_nodes']
  if proxy_services['redborder-monitor']
    action :add
  else
    action :remove
  end
end

rbscanner_config 'Configure redborder-scanner' do
  scanner_nodes node.run_state['sensors_info_all']['scanner-sensor']
  engine_group 'redborder-satellite'
  if scanner_nodes.any?
    action [:add]
  else
    action [:remove]
  end
end

rb_net_tools_config 'Configure redborder-net-tools' do
  cdomain     node['redborder']['cdomain']
  sensor_uuid node['redborder']['sensor_uuid']
  rb_webui    "webui.service.#{node['redborder']['cdomain']}"
  if proxy_services['redborder-net-tools']
    action [:add]
  else
    action [:remove]
  end
end

rb_netflow2kafka_config 'Configure redborder-netflow2kafka' do
  if proxy_services['redborder-netflow2kafka']
    sensors node.run_state['sensors_info']['flow-sensor']
    memory node['redborder']['memory_services']['redborder-netflow2kafka']['memory']
    action [:add]
  else
    action [:remove]
  end
end

rb_sflow2kafka_config 'Configure redborder-sflow2kafka' do
  if proxy_services['redborder-sflow2kafka']
    sensors node.run_state['sensors_info']['flow-sensor']
    sflow2kafka_ip node['ipaddress']
    memory node['redborder']['memory_services']['redborder-sflow2kafka']['memory']
    action [:add]
  else
    action [:remove]
  end
end

# logstash has been replaced by redborder-vortex: clean up nodes upgraded from older versions
service 'logstash' do
  ignore_failure true
  action [:stop, :disable]
  only_if 'rpm -q logstash'
end

%w(logstash logstash-rules redborder-logstash-plugins).each do |pkg|
  dnf_package pkg do
    action :remove
    # rpm -q matches the package name, not Provides (redborder-vortex Provides: logstash)
    only_if "rpm -q #{pkg}"
  end
end

%w(/etc/logstash /etc/systemd/system/logstash.service.d).each do |dir|
  directory dir do
    recursive true
    action :delete
  end
end

file '/etc/logrotate.d/logstash' do
  action :delete
end

rb_vortex_config 'Configure redborder-vortex' do
  cdomain node['redborder']['cdomain']
  flow_nodes node.run_state['sensors_info_all']['flow-sensor']
  vault_nodes node.run_state['sensors_info_all']['vault-sensor']
  device_nodes node.run_state['sensors_info_all']['device-sensor']
  snmp_nodes node.run_state['sensors_info_all']['snmp-sensor']
  redfish_nodes node.run_state['sensors_info_all']['redfish-sensor']
  vortex_pipelines node.default['pipelines']
  if !vortex_pipelines.nil? && !vortex_pipelines.empty?
    action [:add]
  else
    action [:remove]
  end
end

# The flow agent writes arp.conf before rsyslog restarts below, so an old arp.conf does not hold 514
rb_flow_agent_config 'Configure rb-flow-agent' do
  if proxy_services['redborder-flow-agent']
    action [:add]
  else
    action [:remove]
  end
end

# redborder-syslog2kafka receives the syslog of the vault sensors on 514 and rsyslog keeps only the local logs.
# rsyslog goes first: it restarts at the end of its action, freeing 514 before redborder-syslog2kafka starts
rsyslog_config 'Configure rsyslog' do
  vault_nodes node.run_state['sensors_info_all']['vault-sensor']
  remote_input !proxy_services['redborder-syslog2kafka']
  if proxy_services['rsyslog']
    action [:add]
  else
    action [:remove]
  end
end

rb_syslog2kafka_config 'Configure redborder-syslog2kafka' do
  if proxy_services['redborder-syslog2kafka']
    vault_nodes node.run_state['sensors_info_all']['vault-sensor']
    bind_ips [node['ipaddress']]
    memory node['redborder']['memory_services']['redborder-syslog2kafka']['memory']
    action [:add]
  else
    action [:remove]
  end
end

rbnmsp_config 'Configure redborder-nmsp' do
  memory node['redborder']['memory_services']['redborder-nmsp']['memory']
  flow_nodes node.run_state['proxy_flow_nodes']
  hosts node['redborder']['zookeeper']['zk_hosts']
  mode 'proxy'
  if proxy_services['redborder-nmsp']
    action [:add, :configure_keys]
  else
    action [:remove]
  end
end

n2klocd_config 'Configure n2klocd' do
  mse_nodes node.run_state['sensors_info_all']['mse-sensor']
  meraki_nodes node.run_state['sensors_info_all']['meraki-sensor']
  n2klocd_managers [node.name]
  memory node['redborder']['memory_services']['n2klocd']['memory']
  if proxy_services['n2klocd']
    action [:add]
  else
    action [:remove]
  end
end

# TODO: replace node['redborder']['services'] in action with 'proxy_services'..
rbale_config 'Configure redborder-ale' do
  ale_sensors = node.run_state['sensors_info_all']['ale-sensor']
  if !ale_sensors.empty?
    ale_nodes ale_sensors
    action [:add]
  else
    action [:remove]
  end
end

k2http_config 'Configure k2http' do
  if proxy_services['k2http']
    action [:add]
  else
    action [:remove]
  end
end

# Registration token of the hub cluster (generated per installation by
# rb_configure_leader.sh). It is only used to enrol the satellite key. It lives in
# rBglobal because proxies cannot read the passwords data bag.
hub_registration = {}
begin
  hub_registration = data_bag_item('rBglobal', 'hub').to_hash
rescue
  hub_registration = {}
end

rbsat_config 'Configure redborder-satellite' do
  ftp_backup proxy_services['ftp'] ? true : false
  # redborder-webui backs up devices behind this proxy over SSH through
  # redborder-proxy's rb_device_shell, which every proxy has
  device_shell true
  # vulnerability scans of the scanner sensors created on this proxy
  scanner (node.run_state['sensors_info_all']['scanner-sensor'] || []).any?
  auth_token hub_registration['registration_token'].to_s
  if proxy_services['redborder-satellite']
    action [:add]
  else
    action [:remove]
  end
end

rbcgroup_config 'Configure cgroups' do
  action :add
end

rb_clamav_config 'Configure ClamAV' do
  if proxy_services['clamav']
    action :add
  else
    action :remove
  end
end

rb_chrony_config 'Configure Chrony' do
  if proxy_services['chrony']
    action :add
  else
    action :remove
  end
end

# MOTD
manager = `grep 'cloud_address' /etc/redborder/rb_init_conf.yml | cut -d' ' -f2`

template '/etc/motd' do
  source 'motd.erb'
  owner 'root'
  group 'root'
  mode '0644'
  retries 2
  variables(manager_info: node['redborder']['cdomain'], manager: manager)
end

# TODO: replace node['redborder']['services'] in action with 'proxy_services'..
# freeradius_config 'Configure radiusd' do
#   flow_nodes node.run_state['sensors_info_all']['flow-sensor']
#   mode 'proxy'
#  action (node['redborder']['services']['radiusd'] ? [:config_common] : [:remove])
# end

template '/etc/sudoers.d/redBorder' do
  source 'redBorder.erb'
  cookbook 'rb-proxy'
  owner 'root'
  group 'root'
  mode '0440'
  retries 2
end
