class controller_epoxy::rsyslog inherits controller_epoxy::params {

      file {'ignore_nagios':
          source      => 'puppet:///modules/controller_epoxy/ignore-systemd-session-slice-nagios.conf',
          path        => '/etc/rsyslog.d/ignore-systemd-session-slice-nagios.conf',
          backup      => true,
          owner   => root,
          group   => root,
          mode    => "0644",
          notify => Service['rsyslog'],
         }
}
