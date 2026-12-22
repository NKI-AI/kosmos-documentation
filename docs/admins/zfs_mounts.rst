==========
ZFS mounts
==========

User home folders and project folders are physically stored on ``rhea``\ . These are mounted via ``/etc/fstab`` to ``/home`` and ``/mnt/rhea/projects`` on each node. These lines in ``/etc/fstab`` are written by Ansible: ``playbooks/slurm-cluster/create_mounts.yml`` in the ``kosmos-cluster`` repository.
