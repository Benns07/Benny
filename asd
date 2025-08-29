#include <stdio.h>
#include <string.h>

int main() {
    int male = 0, female = 0, total = 0;
    char sex[10];
    char again;

    printf("=== Mr. Tan's IT Seminar Registration ===\n");

    do {
        // Input sex only
        printf("\nEnter participant sex (Male/Female): ");
        scanf("%s", sex);

        // Check sex and count
        if (strcmp(sex, "Male") == 0 || strcmp(sex, "male") == 0) {
            male++;
        } 
        else if (strcmp(sex, "Female") == 0 || strcmp(sex, "female") == 0) {
            female++;
        } 
        else {
            printf("Invalid input. Please enter Male or Female.\n");
            continue; // ask again
        }

        // Update total
        total++;

        // Add another?
        printf("Add another participant? (Y/N): ");
        scanf(" %c", &again);

    } while (again == 'Y' || again == 'y');

    // Display summary
    printf("\n--- PARTICIPANT SUMMARY ---\n");
    printf("Male   : %d\n", male);
    printf("Female : %d\n", female);
    printf("Total  : %d\n", total);

    // Final decision
    if (total > 500) {
        printf("\nResult: The seminar WILL be held.\n");
    } else {
        printf("\nResult: The seminar will NOT be held.\n");
    }

    return 0;
}
