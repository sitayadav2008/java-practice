#!/bin/bash
start_date="2023-02-10"
end_date="2023-02-16"

# Random commit messages ka array
messages=(
    "Added daily practice file"
    "Worked on Java basics"
    "Practiced problem-solving"
    "New Java exercise"
    "Daily coding grind"
    "Small steps every day"
    "Another day, another file"
    "Improved logic skills"
    "Coding is fun!"
)

current_date="$start_date"
while [ "$(date -d "$current_date" +%Y-%m-%d)" != "$(date -d "$end_date + 1 day" +%Y-%m-%d)" ]; do
    file_name="Practice_$(date -d "$current_date" +%Y%m%d).java"

    echo "public class Practice_$(date -d "$current_date" +%Y%m%d) {
        public static void main(String[] args) {
            System.out.println(\"Practice for $current_date\");
        }
    }" > $file_name

    git add $file_name

    # Random commit message pick karna
    rand_index=$((RANDOM % ${#messages[@]}))
    commit_msg="${messages[$rand_index]} ($current_date)"

    GIT_COMMITTER_DATE="$current_date 12:00:00" \
    git commit --date="$current_date 12:00:00" -m "$commit_msg"

    current_date=$(date -d "$current_date + 1 day" +%Y-%m-%d)
done





