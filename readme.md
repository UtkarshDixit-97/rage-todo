# Project Proposal

## 1. SQL Adapter for Background Tasks - Mentored by @cuneyter @rsamoilov

---

# 2. Project Size

* Hard (~175 hours)
- The project Involves removing of disk-based WAL and moving the logs to SQL db.

---

# 3. Project Length

> Medium project (~175 hours) over 12 weeks.

---

# 4. Abstract

- **What the project is** - Rage depends on ephimeral storage, i.e, disk based WAL strrategy to store deffered task. This is to shift the WAL fgrom disk to SQL, and also to later monitor Performance across multiple workers and see if any issue occurs.
- **Why it matters** - This would solve the issue of failure of disk and memory (RAM) , it will increase performance as Disk based can be slow on writeups as marshalling can be costly and other operations can may increase CPU cycles
- **What the final result will be** - The WAL logs would be stored in SQL db, and after deffered task is finished it would update only the subsequent entry in SQL, rathen fluishing entire WAL log file by removing the job entry and then rrewriting WAL log.
- **Note** - We will still preserve all existing queue/fiber behavior, only changing persistence layer.

---

# 5. Problem Statement

- **What exists today** - When a deffered task is enqueued , Rage enqueues the task in memory log (RAM), and then write the same entry in WAL log in disk (an append only approach via marshalling), Then later a scheduler schedules the fiber for deffered task from in memory structure , when and if the task is successfully completed the in memory storage is updated wrt to the status of the deffered task, and same is applied to WAL log in disk. If the job fails , the queue updates to retry the task and same is reflected in logs
* <Limit></Limit>   ations or issues
  * Need to implement locks later on db for logs because if we read tasks from DB then possibility of multiple workers trying to run the same task would be there resulting in running same task multiple times. Hence lock based queue log on db level, and when a task needs to be queued in fiber, the fiber would acquire a lock, and then update record after successfull completion and then release the lock after saving the log in SQL DB.
  * id should be based on UUID
* Why this problem matters to the Ruby ecosystem - Rage is excellent as a standalone framework and can also work in sync with rails. It lacks distributed queue management, Deffered task work well in offloading task to background but this behavioris supported by disk based backup. For Rage to ddruly be distributed this should be offloaded to SQL and then Deffered task scheduler be modified to handle distributed application server architecture

---

# 6. Proposed Solution

* Architecture overview - Implemented a lightweight, cloud-native SQL adapter for Rage::Deferred to replace the disk-based WAL. The adapter persists deferred tasks durably in a SQL database while keeping task execution local to the same process.
* Key components -
  - Rage::Deferred::Backends::SQL – The main adapter implementing add, remove, and pending_tasks
  - Rage::Deferred::Queue – Uses the backend for persistence and replay
  - Automatic table creation (rage_deferred_tasks) with task_id (UUID), serialized_task, publish_at, and status
  - Configuration integration via Rage.configure { config.deferred.backend = :sql }

* Implementation strategy -
  - Database access during framework boot so we can create rage_deferred_tasks table(later on checking pending_tasks[], which will return pending or failed tasks )
  - For any task which is referred we will store log in db table before enqueing it in memory
  - On task is scheduled and completed (remove), the row is deleted instead of marked for deletion

* Technologies or libraries involved
  - ActiveRecord (for connection management and schema operations)
  - SQLite3 (currently tested) / PostgreSQL/MySQL (future implementation if proposal is accepted in GSOC)
  - Rage’s Fiber Scheduler + custom ConnectionPool extension
  - SecureRandom.uuid for task IDs

Diagrams or pseudo-code are encouraged.


---

# 7. Project Deliverables

* Implement a SQL backend for Rage Deferred WAL storage
* Implemting pending_tasks feature to get tasks from SQL which couldn't be completed due to process failure/termination
* Updating SQL table and remove the entry once the task is completed.
* Working documentation of entire feature
* End to End test coverage
* Release working prototype or production implementation which can be extended for having locks etc

---

# 8. Timeline / Milestones (12 weeks)

### Week 1 - Community Bonding

* Study codebase
* Discuss architecture with mentors
* Finalize project design

### Week 2 - 7

* Implement core functionality

### Week 8 - 9

* Write Documentation & Tests
* Discuss edge cases and performance scenarios

### Week 10 - 11

* Stress test with k6
* Optimization and improvements

### Final Phase - Week 12

* Stabilization
* Final evaluation and submission

---

# 9. Related Work

Show that you understand the ecosystem.

Include:

* Existing tools or approaches
* Prior related work
* Alternatives and trade-offs

---

# 10. Previous Contributions

Provide links to:

* GitHub contributions
* Pull requests
* Open source projects
* Relevant technical work

Contributions to Ruby projects are strongly encouraged.

---

# 11. About You

I am a Self taught hobbyist, Full Stack Developer with over 4 years of hands-on expertise in building scalable, maintainable, and highperformance web applications. Proven track record in full-stack development, REST API design, system architecture.. Skilled in Ruby, Rails, Go, JS/TS, PostgreSQL and DevOps practices. Trying to stay sharp by participating in GSOC and conributing more on Open source while I figure out some other aspects of my life.

Include:

* Background  - College Dropout From Jami Hamdard University (Bachelors in Computer Applications)
* Programming experience
* Ruby experience
* Why you want to work on this project

---

# 12. Availability

Mention:

* Weekly availability
* Exams or other commitments
* Any expected breaks during the program

---

# 13. Communication Plan

Explain how you plan to communicate with mentors.

Examples:

* Weekly progress updates
* GitHub issues / PRs
* Discord or mailing list discussions

---

# 14. Additional Notes (Optional)

Anything else mentors should know.

---

<!--
✅ **Tips for a strong proposal**

* Start contributing to the project **before submitting a proposal**
* Show familiarity with the codebase
* Provide realistic timelines
* Communicate with mentors early
-->
