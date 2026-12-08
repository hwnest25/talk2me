# Specification: docs/use_cases/UC-P02_ManageLearnerProfile.md
@UC-P02
Feature: Manage learner profile
  As a learner with a local profile
  I want to see, change or delete what Talk2Me keeps about me
  So that feedback fits my current language and level and I stay in control of my data.

  Background:
    Given the learner has completed local onboarding

  @P06 @happy
  Scenario: Show the profile and what feedback requests include
    Given entry "entry-1" has saved audio and a non-empty transcript
    And entry "entry-1" already has saved feedback
    When I open my profile
    Then the profile shows language "English", level "Intermediate" and entry count 1
    And the learning patterns sent with feedback requests are listed
    And no learner data has been transmitted

  @P07 @happy
  Scenario: Change language and level for new entries
    Given entry "entry-1" has saved audio and a non-empty transcript
    When I open my profile
    And I select "Edit profile"
    And I choose target language "German" and level "Advanced"
    And I select "Save changes"
    Then exactly one completed profile is saved with language "German" and level "Advanced"
    And the profile shows language "German", level "Advanced" and entry count 1
    And existing entries are unchanged
    When I go back to the journal
    And I select "Record"
    And I speak for 45 seconds and select "Stop and save"
    Then the latest entry is recorded in "German"

  @P08 @A1
  Scenario: Discard unsaved profile changes
    When I open my profile
    And I select "Edit profile"
    And I choose target language "German" and level "Beginner"
    And I select "Cancel"
    Then the profile shows language "English", level "Intermediate" and entry count 0
    And exactly one completed profile is saved with language "English" and level "Intermediate"

  @P09 @A2
  Scenario: Retry a failed profile update
    Given the next profile save will fail
    When I open my profile
    And I select "Edit profile"
    And I choose target language "German" and level "Advanced"
    And I select "Save changes"
    Then "Changes not saved" is displayed
    And exactly one completed profile is saved with language "English" and level "Intermediate"
    When I select "Try again"
    Then exactly one completed profile is saved with language "German" and level "Advanced"

  @P10 @A3
  Scenario: Delete all local data
    Given entry "entry-1" has saved audio and a non-empty transcript
    And entry "entry-1" already has saved feedback
    When I open my profile
    And I select "Delete all my data"
    And I select "Delete everything"
    Then no local data or audio remains
    And the welcome screen is displayed

  @P11 @A5
  Scenario: Keep all data when deletion fails
    Given entry "entry-1" has saved audio and a non-empty transcript
    And the next data deletion will fail
    When I open my profile
    And I select "Delete all my data"
    And I select "Delete everything"
    Then "Data not deleted" is displayed
    And existing entries are unchanged
    And exactly one completed profile is saved with language "English" and level "Intermediate"
