Task division
================
This page describes tasks for RHPC administrators and the people responsible for them.

Roles
-----

.. list-table::
   :header-rows: 1

   * - Name
     - Role
   * - Andrea
     - Data management, directories/QoS requests, Ansible
   * - Daan
     - ACL, Ansible duties
   * - George
     - AI for Oncology representative, account creations, directories/QoS requests
   * - Jonas
     - Head of facility
   * - Joren
     - DeepOps/Ansible main cluster setup
   * - Kevin
     - Radiology representative
   * - Kosmas
     - Cluster performance/updates, bug fixing, Ansible
   * - Razvan
     - Data management
   * - Tim
     - Cluster performance/updates, bug fixing, Ansible
   * - Vanessa
     - ZFS snapshot management

QoS Administration
------------------

**Task:** Monitoring the request channel and asking admins for opinions whether requests
are reasonable. Then changing the QoS settings accordingly and setting a reminder to
revert it.

Project/home/data folder administration
---------------------------------------

**Task:** Monitoring storage space allocation in project/home/data folders and snapshot
management.

Tape backups
------------

**Task:** Monitoring tape backups and ensuring that they are running correctly.

Slurm quirk/crash investigations
--------------------------------

**Task:** Investigating slurm quirk/crash.

    a. kill task failed
    b. Jobs on nearly-full machines not getting allocated

Minor ansible tasks
-------------------

**Task:** Minor ansible tasks.

Patch Monday tasks
-------------------

**Task:** All tasks that are associated with patch Monday.

    a. Reservations
    b. Reviving cluster
    c. Wipe /processing disks
    d. Make playbook?
    e. Ask Ameer about patching workflow
    f. Iptables


GPU utilization monitoring
--------------------------

**Task:** Monitoring GPU utilization and contacting users upon suboptimal usage.

Documentation updates
----------------------

**Task:** Updating documentation when necessary.

DeepOps upstream merge
----------------------

**Task:** DeepOps upstream merge and testing.
