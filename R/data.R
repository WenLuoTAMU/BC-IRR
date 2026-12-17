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

#' Rate of Teacher Praise (Dufrene et al., 2012)
#'
#' Data from a study examining the effects of direct behavioral consultation
#' on the use of praise by four Head Start teachers. This dataset follows
#' a nonconcurrent multiple-baseline design across teachers.
#'
#' @format A data frame with 60 rows and 5 variables:
#' \describe{
#'   \item{Subject}{Identifier for the teacher (1, 2, 3, or 4)}
#'   \item{Session}{Session number (time variable)}
#'   \item{Y}{Number of praise statements per minute}
#'   \item{Phase}{Experimental phase indicator (0 = Baseline, 1 = Intervention)}
#'   \item{Duration}{Observation session duration in minutes (20)}
#' }
#' @source Dufrene, B. A., Parker, K., Menousek, K., Zhou, Q., Harpole, L. L.,
#' & Olmi, D. J. (2012). Direct behavioral consultation in Head Start to
#' increase teacher use of praise and effective instruction delivery.
#' \emph{Journal of Educational and Psychological Consultation}, 22(3), 159–186.
"Dufrene2012"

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

#' Proportion of Intervals with Challenging Behavior (Zhu et al., 2026)
#'
#' This dataset contains the same observations for six children with autism
#' as Zhu2026. For illustration, the percentages were divided by 100 and
#' rounded to two decimal places to express the outcomes as proportions.
#'
#' @format A data frame with 87 rows and 5 variables:
#' \describe{
#'   \item{Subject}{Child identifier: 1 = Jie, 2 = Yiyi, 3 = Wei,
#'     4 = Lanlan, 5 = Ningfeng, 6 = Meisheng.
#'     Children 1--3 and 4--6 form the two designs, respectively.}
#'   \item{Session}{Session number (time variable)}
#'   \item{Y}{Proportion of intervals with challenging behavior (0–1)}
#'   \item{Phase}{Experimental phase indicator (0 = Baseline, 1 = Intervention)}
#'   \item{Total}{Number of observation intervals per session (60)}
#' }
#' @source Zhu, J., Machalicek, W., & Wei, Q. (2026). Remote delivery of
#' culturally adapted prevent-teach-reinforce for families with Chinese
#' American families of young autistic children.
#' \emph{Frontiers in Psychiatry}, 17, 1783825.
"Zhu2026Proportion"
