# Tasks

## Apples

### Lockout

The last sysadmin we fired configured this PC. He didn't follow our standard procedures and we can't access this machine.
Can you get in for us?

<!-- ### Networks -->
<!---->
<!-- We also need to get the networking right...none of the repos are configured, I'm not even sure we can contact the server called `tree`. -->
<!---->
### Firewalls

Can you make sure ssh is still accessible so the server we can reach it?

### NTP

Don't forget to sync the time too, some of our processes need it, `tree` has the server we use.
<!-- TODO: Mix up initial timezones to make this more evident -->
### File Searching

We need to do an audit of our `/usr` directory, they want a list of all the files in that directory that are greater than 3MB and less than 10MB. Can you stick those in `/bigfiles/audit.txt`?

They also want one for any files in the `/etc` directory that have been modified less than 30 days ago, I guess they want to make sure he didn't modify anything else. Stick that here `/var/admin/etc_modified/` they want copies.

### Scripting
Our team loves the script we used to have, it was called `career` and when you ran it, you could put in your job title like "developer" and it would spit out "Hello, code monkey!" or "sysadmin" and it would say "We know you actually run things" do you think you can make that? It should probably go in `/usr/bin/`

### Users

We have some new employees! If the groups aren't there, then make them.
Here's the details
- mary, with group HR, user id of 2030
- adam, a replacement sysadmin so give him admin rights here, with a uid of 2050
- jacob, he's a developer, id of 2060 oh he's also a korn shell user? Whatever that is

Oh and use that script to change all their passwords to the default "P@ssword1" 
It was really handy, you just supply all the users, space separated and it asks for a password and it sets for each one. Super nice. It was in `/root/user_resets.sh` if...you don't see it well you know what to do.

You remembered to make sure their passwords expire so they have to change it right?

### Autofs

Hey, there's another sysadmin named bobby, he's a big fan of migrating his home directory where ever he goes so he made sure it was exported on the server. Can you set up autofs so when he navigates to `/admins/bobby` he can access his files? His uid is 5000 btw, it's nice to keep it consistent.

## Oranges

### Disks
The engineers have said they needed a lvm, with 32 extents and the a volume group with 20MB of physical extents. I really don't know what that means, but they said it and they want it on `/dev/vdb` as an `ext4` and mounted on `/mnt/prod_lv`  they also wanted the other things to have that same `prod_` naming scheme.

The devs apparently want more space on the developer logical volume, they want about 250MB, I'm not sure what it's at now, but can you fix that?

And one of the chief engineers needs a file from `apples` it was in `/var/progs/results.txt` can you put that in his documents folder? He also needed a swap partition on the `/dev/vdb`, you were just messing with that, so it should be easy.

### Software

We have a few things we need, 
sysadmins want tmux, developers want neovim and emacs, engineers want stress-ng for their stress tests.
The repo? I thought it was on the server, probably on like `repo`

Oh one of them actually requested the newer version of neovim, I think that was on the flathub I think?

### Links and Sharing

The developer `carmack` has a file in his home directory that he uses for the project in `/projects/important_code.c`, he hates working out of the project directory for some reason, he heard there's a link solution that could help so when you copy it the entire file gets copied. Can you implement that?

Can we also get a shortcut for the `/projects` directory in `trenton`'s home directory?

Oh and we had some file permission errors, we want all developers to have read and write access to the `/projects` directory. We want to deny all HR people and also bobby, he tends to snoop a lot.

### Automation

Engineers are requesting a backup of some logs in `/engineers/tests/` they want all those backed up in a compressed tar into `/engineers/backups/YY-MM-DD_backup.tgz` automated to happen every day. Finish making the script in the `/root/backups.sh`

The devs also want their tools updated so can you setup a cron to run the `/root/updatetools.sh` script every monday at midnight?



### Security and logs
One of the devs was running a test server in their directory, the user was `doug` can you check why his server wasn't working? 

One of our sysadmins also noticed that the logs aren't permanent, we're not linux gurus can you fix that so we can see things from previous boots?

### Misc

Some devs were runnng a web server out of the typical directory. But they're not able to get any response except 404. They mentioned the port changed but surely that should still work? You got this.

There's a process that needs to have it's priority changed, someone said it was called `longrunning.sh` to 20 to lower it on the priority stack. Also there's a rogue process hogging up some cpu can you find it and kill it?

<!-- `lola` was trying to make a script, she said it looks perfectly fine but she just can't run it! Can you help her? -->
<!---->
<!-- Database people were complaining about their logs being to big, they heard about a solution that can have the data compress as it writes and they can like have 100mb of logs on a 50mb disk. Can you check that out? -->

Oh, you should probably make yourself an account and change the root password to the same as it is on oranges.




