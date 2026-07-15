import shutil
import os
from datetime import datetime
source_dir = "./my_data"
backup_dir = "./backup_folder"

#Ensure the save folder exists
os.makedirs(backup_dir,exist_ok=True)

#Generate time_temp_file
timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
archive_name = f"{backup_dir}/backup_{timestamp}"

try:
    # Comperssing the file and move it
    shutil.make_archive(archive_name, 'zip', source_dir)
    print(f"SUCCESS: Backup created at {archive_name}.zip")
except Exception as e:
    print(f"ERROR: Failed to create backup. {e}")
