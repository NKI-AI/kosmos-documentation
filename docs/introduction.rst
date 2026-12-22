============
Introduction
============

.. contents::

The AI for Oncology group has a compute cluster in the NKI data center named Kosmos.

Resource sharing
================

In a typical setting, multiple users will use the same server simultaneously. Therefore, consider the amount of CPU, GPU, and memory you use. For instance on galileo there are 128 cores (64 effective), 8 GPUs and 980GB of memory. So if you use 1 GPU, you can use up to 16 cores and 120GB of CPU memory to evenly use the available resources.

Kosmos uses scheduling set by slurm. We have a description on :ref:`how to use slurm<slurm-usage-guide>`.

The :ref:`storage<storage>` page mentions the available storage options. On each machine there is a mounted path ``/mnt/`` linking to a file server. This path can be used to store archives which are considered to be *raw data,* for instance, .svs or dicom files. These folders can only be created by admins and are supposed to be read-only. Processed files, or temporary files for which you have a script that converts the raw archive to data used for your model can be stored in your own home directory.

The :ref:`Training/ Inference on Cluster Best Practices<practices>` page mentions best practices for training
or performing inference on the cluster.

Hardware
========

Below lists the current available hardware.

.. _gpu-nodes:

GPU nodes
---------

+--------------+-------------+---------------------------------+------+------+---------+
| PARTITION    | NODE        | GPU TYPE                        | CPUS | GPUS | MEM (G) |
+==============+=============+=================================+======+======+=========+
| a100         | euctemon    | NVIDIA A100 80GB                | 128  | 8    | 980     |
+--------------+-------------+---------------------------------+------+------+---------+
| a100         | eudoxus     | NVIDIA A100 80GB                | 128  | 8    | 980     |
+--------------+-------------+---------------------------------+------+------+---------+
| h100         | herakles    | NVIDIA H100 80GB                | 192  | 8    | 1470    |
+--------------+-------------+---------------------------------+------+------+---------+
| a6000        | aristarchus | NVIDIA RTX A6000 48GB           | 128  | 5    | 980     |
+--------------+-------------+---------------------------------+------+------+---------+
| a6000        | galileo     | NVIDIA RTX A6000 48GB           | 128  | 8    | 980     |
+--------------+-------------+---------------------------------+------+------+---------+
| a6000        | ptolemaeus  | NVIDIA RTX A6000 48GB           | 128  | 7    | 980     |
+--------------+-------------+---------------------------------+------+------+---------+
| rtx2080ti    | alanturing  | NVIDIA GeForce RTX 2080 Ti 11GB | 40   | 8    | 489     |
+--------------+-------------+---------------------------------+------+------+---------+
| rtx2080ti    | hamilton    | NVIDIA GeForce RTX 2080 Ti 11GB | 40   | 8    | 244     |
+--------------+-------------+---------------------------------+------+------+---------+
| rtx8000      | roentgen    | NVIDIA Quadro RTX 8000 48GB     | 40   | 4    | 244     |
+--------------+-------------+---------------------------------+------+------+---------+

The table shows the GPUs that were in service in December 2026; broken cards are left out. ``nodestat -g`` shows the current numbers.

Storage nodes
-------------

.. list-table::
   :header-rows: 1

   * - Hostname
     - Storage
     - Network connection
     - Specifications
     - Software stack
     - Backup
     - Installed
   * - storage01
     - ±261TB
     - 10 Gbps
     - 2x Xeon Silver 4208 - 8 core / 192 GB RAM
     - FreeNAS
     - No
     - February 2021
   * - kronos
     - ±400TB
     - 40 Gbps
     - 2x Xeon Silver 4208 - 8 core / 192 GB RAM
     - Ubuntu, ZFS
     - Yes, for specific folders
     - July 2022
   * - rhea
     - ±400TB
     - 40 Gbps
     - 2x Xeon Silver 4208 - 8 core / 192 GB RAM
     - Ubuntu, ZFS
     - Yes, for specific folders
     - July 2022


CPU nodes
---------

.. list-table::
   :header-rows: 1

   * - Hostname
     - CPUs
     - Memory
     - Scratch
     - Network
     - Installed
     - Status
   * - gaia
     - 256 cpu cores
     - 490GB
     - ±87TB
     - 40 Gbps
     - 2023
     - CPU only node. Access through slurm


The CPU nodes can be used for all kinds of tasks which do not require GPUs, such as preprocessing data, running tensorboard, etc.

Useful command for resources
----------------------------

.. list-table::
   :header-rows: 1

   * - Command
     - Possible flags
     - Description
   * - ``nodestat``
     - ``-j``
     - Gives a list of the nodes and the resources they have/ that are available. Check out :ref:`nodestat-command` for more information.
   * - ``df``
     - ``-h <folder>``
     - Shows the quota of a home or project folder and how much space is left, e.g. ``df -h ~`` for your home folder

Hardware or configuration errors
================================

If you encounter a problem which is likely due to configuration or hardware failure, you can check in the Slack channel ``#tech-hpc-cluster`` with others, or if you are sure immediately contact the admins: `rhpc-admin@nki.nl <mailto:rhpc-admin@nki.nl>`_.

.. _installed-software:

Installed software
==================

There is no central package manager on the cluster: Spack is no longer installed and there are no environment modules to load. Install the software you need in your own conda or Python virtual environment. If that is not enough, use a container: Apptainer, the new name of Singularity, is installed on the compute nodes, see :doc:`singularity`.
