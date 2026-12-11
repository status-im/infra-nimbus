# Description

This role creates a [ZFS](https://openzfs.org/) pool from all unused disks of a host, with one dataset per kind of data.

For more details see the issue:
- https://github.com/status-im/infra-nimbus/issues/287

# Configuration

```yaml
zfs_pool_enabled: true
zfs_pool_name: 'ethdata'
zfs_pool_type: 'raidz1'
zfs_pool_datasets:
  - { name: 'data',   mountpoint: '/data',   recordsize: '16K' }
  - { name: 'docker', mountpoint: '/docker', recordsize: '64K' }
```

Disks that still hold old MD arrays or filesystems, like after an OS reinstall, have to be wiped first:
```sh
ansible-playbook ansible/hoodi.yml -l geth-01.ih-eu-mda1.nimbus.hoodi -t zfs-pool -e zfs_pool_wipe=true
```

# Management

```sh
zpool status ethdata
zfs list -r ethdata
```
