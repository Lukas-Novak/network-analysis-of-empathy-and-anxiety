import os
import glob

files = os.listdir()
name_of_searched_file = ".netrc"

if not name_of_searched_file in files:
    print("The file exists.")
else:
     user_input = input("The file does not exist should I try ti download it from Google drive. Hit Enter if 'Y'. Escape if 'N'")
     if user_input == "Y":
          print("Downloading file from Google drive")
     elif user_input == "N":
          print("You dont want to download, quitting....") 