#' Task Engagement and Math Performance (Ota & DuPaul, 2002)
#'
#' Data from a study examining the effects of supplemental computer instruction
#' on math performance for three students with ADHD. This dataset follows an
#' A-B replication design across subjects.
#'
#' @format A data frame with 46 rows and 4 variables:
#' \describe{
#'   \item{Subject}{Identifier for the student (1, 2, or 3)}
#'   \item{Session}{Session number (time variable)}
#'   \item{Y}{Outcome variable (Math performance/score)}
#'   \item{Phase}{Experimental phase indicator (0 = Baseline, 1 = Intervention/Computer Instruction)}
#' }
#' @source Ota, K. R., & DuPaul, G. J. (2002). Task-engagement and mathematics
#' performance in children with attention-deficit hyperactivity disorder: Effects
#' of supplemental computer instruction. \emph{School Psychology Quarterly}, 17(3), 242–257.
"OtaDuPaul2002"

#' Challenging Behavior (Zhu et al., 2026)
#'
#' Data from a study examining the effects of culturally adapted
#' Prevent-Teach-Reinforce for Families on challenging behavior for six
#' children with autism. This dataset includes two multiple-baseline designs
#' across participants, approximately extracted from Figures 1 and 2.
#'
#' @format A data frame with 87 rows and 5 variables:
#' \describe{
#'   \item{Subject}{Child identifier: 1 = Jie, 2 = Yiyi, 3 = Wei,
#'     4 = Lanlan, 5 = Ningfeng, 6 = Meisheng.
#'     Children 1--3 and 4--6 form the two designs, respectively.}
#'   \item{Session}{Session number (time variable)}
#'   \item{Y}{Percentage of intervals with challenging behavior (0–100)}
#'   \item{Phase}{Experimental phase indicator (0 = Baseline, 1 = Intervention)}
#'   \item{Total}{Number of observation intervals per session (60)}
#' }
#' @source Zhu, J., Machalicek, W., & Wei, Q. (2026). Remote delivery of
#' culturally adapted prevent-teach-reinforce for families with Chinese
#' American families of young autistic children.
#' \emph{Frontiers in Psychiatry}, 17, 1783825.
"Zhu2026"
