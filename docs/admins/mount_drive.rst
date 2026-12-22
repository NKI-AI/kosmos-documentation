===============
Mounting drives
===============

Mount /processing drives on gaia
^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

The ``/processing`` disk of each GPU node is mounted on ``gaia`` at ``/mnt/processing/<server_name>``. This is set up by Ansible from the ``kosmos-cluster`` repository, so do not edit ``/etc/exports`` or ``/etc/fstab`` by hand.

To add a node, list it under ``[scratch-node]`` in ``config/inventory`` and run:

.. code-block:: bash

    ansible-playbook -K playbooks/slurm-cluster/mount_scratch_disks.yml

This exports ``/processing`` on the GPU nodes and mounts it on gaia.

Mount network drive
^^^^^^^^^^^^^^^^^^^
To mount a network drive in WSL on a Windows PC use:

.. code-block:: bash

    sudo mount -t drvfs Z: image-group-teuwen/
