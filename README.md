# test_components

 DropBox Set up

 Part 1: Create the App in the Dropbox App ConsoleGo to the Dropbox App Console ([https://www.dropbox.com/developers/apps]) and sign in with your admin Dropbox account(if you don't have an account , register first).

 Click Create app in the top-right corner. 

 Step 1. Choose an API, select Scoped access.   

 Step 2. Choose the type of access you need, select App folder.This gives your app access only to its own dedicated folder (for example, /Apps/MyFlutterAppUploads) rather than your entire Dropbox.

 Step 3. Name your app, type a unique name (for example, MyFlutterAppUploads) and click Create app.


 Part 2: Enable Required Permissions (Scopes)

 Step 1: Inside your newly created app page, open the Permissions tab. 

 Step 2:Check the permissions you need for uploading photos and creating/checking shared links:
    files.content.write — Required to upload files (POST /2/files/upload).   
    files.metadata.read — Helpful for reading file metadata/paths safely.   
    sharing.write — Required to create shared links (POST /2/sharing/create_shared_link_with_settings).   
    sharing.read — Helpful for listing existing shared links (POST /2/sharing/list_shared_links).  

Step 3: Scroll to the bottom and click Submit to save your permission changes. 


