import '../models/job.dart';

final List<Job> allJobs = [
  Job(
    title: 'Barista',
    company: 'CoffeeHouse',
    city: 'Berlin',
    salary: '€1,400/mo',
    schedule: 'Part-time',
    description: 'Make great coffee and serve customers.',
    isUrgent: true,
  ),
  Job(
    title: 'Delivery Driver',
    company: 'SpeedRun Logistics',
    city: 'Hamburg',
    salary: '€1,800/mo',
    schedule: 'Full-time',
    description: 'Deliver packages across the city.',
    isUrgent: false,
  ),
  Job(
    title: 'Cashier',
    company: 'FreshMart',
    city: 'Munich',
    salary: '€1,200/mo',
    schedule: 'Part-time',
    description: 'Handle transactions and assist shoppers.',
    isUrgent: true,
  ),
  Job(
    title: 'Warehouse Worker',
    company: 'BoxFlow GmbH',
    city: 'Frankfurt',
    salary: '€1,600/mo',
    schedule: 'Full-time',
    description: 'Organize and manage inventory.',
    isUrgent: true,
  ),
  Job(
    title: 'Security Guard',
    company: 'SafeZone',
    city: 'Stuttgart',
    salary: '€1,500/mo',
    schedule: 'Full-time',
    description: 'Monitor and secure premises.',
    isUrgent: false,
  ),
  Job(
    title: 'Police',
    company: 'SafeZone',
    city: 'Berlin',
    salary: '€1,700/mo',
    schedule: 'Full-time',
    description:
        'Public safety and order maintenance in the Berlin area. Responsible for patrolling assigned beats, responding to emergency calls, and ensuring the security of citizens.',
    isUrgent: false,
  ),
];
