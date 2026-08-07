import CmuxSidebar
import CmuxWorkspaces
import Foundation

/// Workspace sidebar snapshot value types extracted from `ContentView.swift`, which sits at its file-length budget.
struct SidebarWorkspaceSnapshotBuilder {
    struct PresentationKey: Equatable {
        let showsWorkspaceDescription: Bool
        let usesVerticalBranchLayout: Bool
        let showsGitBranch: Bool
        let usesViewportAwarePath: Bool
        let showsAgentActivity: Bool
        let visibleAuxiliaryDetails: SidebarWorkspaceAuxiliaryDetailVisibility
    }

    struct VerticalBranchDirectoryLine: Equatable {
        let branch: String?
        // Ordered longest → shortest. Empty means no directory to show.
        // First element is the canonical display string when only one is needed.
        let directoryCandidates: [String]

        var directory: String? { directoryCandidates.first }
    }

    struct PullRequestDisplay: Identifiable, Equatable {
        let id: String
        let number: Int
        let label: String
        let url: URL
        let status: SidebarPullRequestStatus
        let isStale: Bool
    }

    struct SurfaceCounts: Equatable {
        let terminalCount: Int
        let browserCount: Int
        /// Number of surfaces with a known coding-agent session, regardless of
        /// whether that agent is running, idle, or waiting for input.
        let codingAgentSurfaceCount: Int

        init(terminalCount: Int = 0, browserCount: Int = 0, codingAgentSurfaceCount: Int = 0) {
            self.terminalCount = terminalCount
            self.browserCount = browserCount
            self.codingAgentSurfaceCount = codingAgentSurfaceCount
        }
    }

    struct Snapshot: Equatable {
        let presentationKey: PresentationKey
        let title: String
        let customDescription: String?
        let isPinned: Bool
        let customColorHex: String?
        let remoteWorkspaceSidebarText: String?
        let remoteConnectionStatusText: String
        let remoteStateHelpText: String
        let showsRemoteReconnectAffordance: Bool
        let copyableSidebarSSHError: String?
        let latestConversationMessage: String?
        let metadataEntries: [SidebarStatusEntry]
        let metadataBlocks: [SidebarMetadataBlock]
        let latestLog: SidebarLogEntry?
        let progress: SidebarProgressState?
        let activeCodingAgentCount: Int
        let surfaceCounts: SurfaceCounts
        let compactGitBranchSummaryText: String?
        let compactDirectoryCandidates: [String]
        let compactBranchDirectoryCandidates: [String]
        let branchDirectoryLines: [VerticalBranchDirectoryLine]
        let branchLinesContainBranch: Bool
        let pullRequestRows: [PullRequestDisplay]
        let listeningPorts: [Int]
        let finderDirectoryPath: String?
        let mediaActivity: BrowserMediaActivity
        // Workspace todo status/checklist; taskStatus is nil when the
        // workspace opted out of status display or the remote todo-controls
        // flag is off. Manual status draws a compact row indicator, while
        // automatic status still only drives the done-row dim.
        let taskStatus: WorkspaceTaskStatus?
        let todoStatusMenuModel: SidebarWorkspaceCompactStatusMenuModel?
        let hasManualTaskStatus: Bool
        let checklistItems: [WorkspaceChecklistItem]
        let checklistCompletedCount: Int
        let checklistTotalCount: Int
        let checklistFirstUncheckedText: String?

        init(
            presentationKey: PresentationKey,
            title: String,
            customDescription: String?,
            isPinned: Bool,
            customColorHex: String?,
            remoteWorkspaceSidebarText: String?,
            remoteConnectionStatusText: String,
            remoteStateHelpText: String,
            showsRemoteReconnectAffordance: Bool,
            copyableSidebarSSHError: String?,
            latestConversationMessage: String?,
            metadataEntries: [SidebarStatusEntry],
            metadataBlocks: [SidebarMetadataBlock],
            latestLog: SidebarLogEntry?,
            progress: SidebarProgressState?,
            activeCodingAgentCount: Int,
            surfaceCounts: SurfaceCounts,
            compactGitBranchSummaryText: String?,
            compactDirectoryCandidates: [String],
            compactBranchDirectoryCandidates: [String],
            branchDirectoryLines: [VerticalBranchDirectoryLine],
            branchLinesContainBranch: Bool,
            pullRequestRows: [PullRequestDisplay],
            listeningPorts: [Int],
            finderDirectoryPath: String?,
            mediaActivity: BrowserMediaActivity,
            taskStatus: WorkspaceTaskStatus?,
            todoStatusMenuModel: SidebarWorkspaceCompactStatusMenuModel?,
            hasManualTaskStatus: Bool,
            checklistItems: [WorkspaceChecklistItem],
            checklistCompletedCount: Int,
            checklistTotalCount: Int,
            checklistFirstUncheckedText: String?
        ) {
            self.presentationKey = presentationKey
            self.title = title
            self.customDescription = customDescription
            self.isPinned = isPinned
            self.customColorHex = customColorHex
            self.remoteWorkspaceSidebarText = remoteWorkspaceSidebarText
            self.remoteConnectionStatusText = remoteConnectionStatusText
            self.remoteStateHelpText = remoteStateHelpText
            self.showsRemoteReconnectAffordance = showsRemoteReconnectAffordance
            self.copyableSidebarSSHError = copyableSidebarSSHError
            self.latestConversationMessage = latestConversationMessage
            self.metadataEntries = metadataEntries
            self.metadataBlocks = metadataBlocks
            self.latestLog = latestLog
            self.progress = progress
            self.activeCodingAgentCount = activeCodingAgentCount
            self.surfaceCounts = surfaceCounts
            self.compactGitBranchSummaryText = compactGitBranchSummaryText
            self.compactDirectoryCandidates = compactDirectoryCandidates
            self.compactBranchDirectoryCandidates = compactBranchDirectoryCandidates
            self.branchDirectoryLines = branchDirectoryLines
            self.branchLinesContainBranch = branchLinesContainBranch
            self.pullRequestRows = pullRequestRows
            self.listeningPorts = listeningPorts
            self.finderDirectoryPath = finderDirectoryPath
            self.mediaActivity = mediaActivity
            self.taskStatus = taskStatus
            self.todoStatusMenuModel = todoStatusMenuModel
            self.hasManualTaskStatus = hasManualTaskStatus
            self.checklistItems = checklistItems
            self.checklistCompletedCount = checklistCompletedCount
            self.checklistTotalCount = checklistTotalCount
            self.checklistFirstUncheckedText = checklistFirstUncheckedText
        }
    }
}
