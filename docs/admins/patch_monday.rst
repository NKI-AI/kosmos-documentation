============
Patch Monday
============

What to run to bring the cluster back online after patch Monday?
----------------------------------------------------------------

If there are any problems starting Slurm, run on atlas:

.. code-block:: bash

    sudo systemctl restart slurmctld
    sudo scontrol reconfigure

If a node doesn't come back, restart Slurm on that node:

.. code-block:: bash

    sudo scontrol reconfigure
    sudo systemctl restart slurmd

If the nodes still can't reach atlas, check whether the patching left firewall rules on atlas that block Slurm:

.. code-block:: bash

    sudo iptables -L -n

Delete the maintenance reservation. As long as it exists, no jobs start:

.. code-block:: bash

    scontrol show reservation
    sudo scontrol delete reservation=<name>

Bring back drained nodes:

.. code-block:: bash

    sudo scontrol update nodename=<name> state=resume
