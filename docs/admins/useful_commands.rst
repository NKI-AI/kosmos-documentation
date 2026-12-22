===============
Useful commands
===============

Switching to individual users
-----------------------------

Switch to user <username>:

.. code-block:: bash
   
   sudo -i -u <username>

Home folders
------------
On rhea there is the create-home function (which has a ``--help``
function)

To change quotas use:

.. code-block:: bash

    sudo zfs set refquota=150G project-pool/network_homes/<username>  # live files
    sudo zfs set quota=300G project-pool/network_homes/<username>     # live files and snapshots together

To look at quota use:

.. code-block:: bash

    zfs get quota,refquota project-pool/network_homes/<username>

Project folders only have a ``quota``:

.. code-block:: bash

    sudo zfs set quota=200G project-pool/projects/<project_name>

Updating slurm parameters
-------------------------
``slurm.conf`` is made by Ansible from the ``kosmos-cluster`` repository, so do not edit it on atlas: the next run would overwrite your change. The settings of the partitions, like which QoS they accept and the default number of CPUs per GPU, are under ``partition_settings`` in ``config/group_vars/slurm-cluster.yml``. Change them there and run ``playbooks/slurm-cluster/slurm.yml``; the README of the repository explains how.

Cluster management for the whole cluster
----------------------------------------
To do cluster management for the whole cluster use ansible on the teuwen-ansible VM. Here you have installed ansible and
you can run playbooks.

To change cluster wide variables look at the repo in ``kosmos-cluster/config/group_vars``

To run ansible playbook run the following command:

.. code-block:: bash

   ansible-playbook -K -l gaia playbooks/slurm-cluster/create_mounts.yml

``-K`` asks for your password at the beginning and uses it to become root on every node. ssh to the nodes uses your Kerberos ticket: run ``kinit`` if ``klist`` shows none. Add ``--check --diff`` to see what would change without changing anything. The
``-l`` option limits to only gaia, the path is the playbook to run.
