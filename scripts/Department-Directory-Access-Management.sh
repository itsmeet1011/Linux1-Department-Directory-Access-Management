#1. Display current directory and home directory
pwd
echo $HOME

#2. Create training_department with all required subdirectories
mkdir training_department
cd training_department
mkdir {linux,cloud,cybersecurity,reports,scripts,archives,incoming,temporary}
ls

#3. Create sample files in the technical departments and monthly reports
touch linux/linux_basics.txt linux/linux_commands.txt linux/linux_permissions.txt
touch cloud/cloud_basics.txt cloud/cloud_services.txt cloud/cloud_storage.txt
touch cybersecurity/security_basics.txt cybersecurity/firewall_notes.txt cybersecurity/network_basics.txt
touch reports/{september,october,november,december}_report.txt
ls linux/ cloud/ cybersecurity/ reports/

#4. Create two hidden files and display them
touch .department_config .training_note
mv .training_note .training_notes
ls -ltra

#5. Copy reports, move incoming files, and rename files
cp reports/*.txt archives/
ls archives/
touch incoming/LinuxGuide.txt incoming/CloudNotes.txt incoming/SecurityCheekList.txt
ls incoming/
mv incoming/LinuxGuide.txt linux/linux_guide.txt
mv incoming/CloudNotes.txt cloud/cloud_notes.txt
mv incoming/SecurityCheekList.txt cybersecurity/security_cheeklist.txt
ls -lrt linux/ cloud/ cybersecurity/

#6. Create a nested Linux structure and recursively copy it
mkdir -p linux/administration/{user,networking,storage}
touch linux/administration/user/user_notes.txt
touch linux/administration/networking/network_notes.txt
touch linux/administration/storage/storage_notes.txt
mkdir linux/backup
cp -r linux/administration/ linux/backup/
tree linux/

#7. Create temporary files with brace expansion and delete selected groups
ls
cd temporary
touch temp_{1..10}.txt
touch log_{1..5}.txt
rm *.log
rm -i temp_1.txt temp_2.txt
cd ..

#8. Attempt rmdir on a nonempty directory, then remove it recursively
pwd
ls linux/
rm linux/backup
rm -r linux/backup
ls linux/

#9. Navigate using absolute and relative paths and display the final hierarchy
pwd
cd linux
pwd 
cd ..
cd $HOME/training_department/reports/
pwd
cd $HOME/training_department
find . -name "*.txt"
tree
