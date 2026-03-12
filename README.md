# Claude Dangerously

Simple setup for a container to run claude with --dangerously-skip-permissions, but, ya know, safer. 

## Setup

Install docker first, then:

* Run `start_container.sh`
* Inside the container, run `/workspace/setup.sh` to set up claude code
* Once set up, run `claude_dangerously.sh` to launch in YOLO mode

You will need to log into claude interactively the first time. 

After that, you can use this container to let claude go ham on whatever you want to work on. The directory that `start_container.sh` lives in is mapped as `/workspace`

