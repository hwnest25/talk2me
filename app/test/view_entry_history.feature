# Specification: docs/use_cases/UC-P01_ViewEntryHistory.md
@UC-P01
Feature: View entry history
  As a learner with saved journal entries
  I want to browse, reopen and delete my entries
  So that I can review what I said and remove recordings I do not want to keep.

  Background:
    Given the learner has completed local onboarding

  @P01 @happy
  Scenario: Browse saved entries newest first
    Given entry "entry-1" has saved audio and a non-empty transcript
    And entry "entry-1" already has saved feedback
    And entry "entry-2" has saved audio and a non-empty transcript
    When I open the entry history
    Then entries "entry-2" and "entry-1" are listed newest first
    And entry "entry-1" is marked as having feedback
    When I open entry "entry-1"
    Then the saved transcript and audio playback are available
    And no audio or transcript has been transmitted

  @P02 @A1
  Scenario: Explain an empty history
    When I open the entry history
    Then the empty history message is displayed

  @P03 @A2
  Scenario: Delete an entry with its feedback and audio
    Given entry "entry-1" has saved audio and a non-empty transcript
    And entry "entry-1" already has saved feedback
    And entry "entry-2" has saved audio and a non-empty transcript
    When I open the entry history
    And I open entry "entry-1"
    And I select "Delete entry"
    And I select "Delete"
    Then entry "entry-1", its feedback and its audio are removed
    And its learning patterns are no longer counted
    And only entry "entry-2" is listed

  @P04 @A3
  Scenario: Keep an entry when deletion is cancelled
    Given entry "entry-1" has saved audio and a non-empty transcript
    When I open the entry history
    And I open entry "entry-1"
    And I select "Delete entry"
    And I select "Keep entry"
    Then existing entries are unchanged
    And no audio has been removed

  @P05 @A4
  Scenario: Retry a failed entry deletion
    Given entry "entry-1" has saved audio and a non-empty transcript
    And entry "entry-1" already has saved feedback
    And the next entry deletion will fail
    When I open the entry history
    And I open entry "entry-1"
    And I select "Delete entry"
    And I select "Delete"
    Then "Entry not deleted" is displayed
    And existing entries are unchanged
    And no audio has been removed
    When I select "Try again"
    Then entry "entry-1", its feedback and its audio are removed
