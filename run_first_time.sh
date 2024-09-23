#!/bin/bash

# ...............................................................
# ...............................................................
# ...............................................................
# ..................................................................................................
# ..............This script shoud be runned when you just cloned a project from a GIT repository (but it still requires some changes to work)
# ..................................................................................................
# ...............................................................
# ...............................................................
# ...............................................................

# Step 1: Build the Docker container
echo "Building Docker container..."
if ! docker-compose up --build -d; then
    echo "Failed to build and start the container."
    exit 1
fi

# Allow some time for the container to initialize
sleep 5

# Debug: List running containers
echo "Listing running containers..."
docker ps

# Step 2: Install libraries using renv::restore()
echo "Restoring R packages inside the Docker container..."
if ! docker-compose exec rstudio Rscript -e "renv::restore(prompt = FALSE); renv::isolate()"; then
    echo "Failed to restore R packages."
    exit 1
fi

# Step 3: Copy `renv` directory to `renv_to_copy`
echo "Copying 'renv' directory to 'renv_to_copy'..."
if ! docker-compose cp rstudio:/home/rstudio/renv ./renv_to_copy; then
    echo "Failed to copy 'renv' directory."
    exit 1
fi

# Debug: List contents of the `renv_to_copy` directory
echo "Contents of 'renv_to_copy' directory:"
ls -al ./renv_to_copy

# Function to handle actions after the container exits
function on_exit {
    echo "Container has exited. Handling 'renv_to_copy'..."
    if [ -d "./renv_to_copy" ] && [ "$(ls -A ./renv_to_copy)" ]; then
        echo "Renaming 'renv_to_copy' to 'renv'..."
        rm -rf ./renv
        mv ./renv_to_copy ./renv
    else
        echo "'renv_to_copy' is empty or does not exist. No action taken."
    fi
}

# Step 4: Stop the Docker container to simulate exit
echo "Stopping Docker container after a delay to allow for setup..."
sleep 10
if ! docker-compose stop rstudio; then
    echo "Failed to stop the Docker container."
    exit 1
fi

# Trap command to catch when the container stops
trap on_exit EXIT

# Wait for the exit trap to execute
echo "Waiting for container to exit. This will handle the 'renv_to_copy'..."
wait

# Note to handle Docker commands on Windows
echo "Note: If encountering 'context canceled' errors on Windows, use Ubuntu terminal to run Docker commands."
