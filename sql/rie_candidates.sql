DROP TABLE IF EXISTS `rie_candidates`;

CREATE TEMPORARY TABLE `rie_candidates` SELECT 
    AdminID,
    MY,
    SAR,
    First_Name,
    Last_Name,
    City,
    Cell_Phone,
    Gender,
    Email,
    AssessorDesc,
    AssessorDate,
    InstructorDesc,
    InstructorDate,
    order_rank
    FROM ( SELECT 
    ra.AdminID,
    ra.MY,
    ra.SAR,
    ra.First_Name,
    ra.Last_Name,
    ra.City,
    ra.Cell_Phone,
    ra.Gender,
    ra.Email,
    ra.CertificationDesc AS AssessorDesc,
    ra.CertificationDate AS AssessorDate,
    ri.CertificationDesc AS InstructorDesc,
    ri.CertificationDate AS InstructorDate, 
    RANK() OVER (PARTITION BY ra.AdminID ORDER BY ra.AdminID, FIELD(ra.CertificationDesc, 'National Referee Assessor' , 'Referee Assessor'), FIELD(ri.CertificationDesc, 'National Referee Instructor' , 'Advanced Referee Instructor',
        'Intermediate Referee Instructor')) AS order_rank
	FROM `crs_rpt_ra` ra
        INNER JOIN
    `crs_rpt_ri` ri ON ra.AdminID = ri.AdminID
WHERE
    ri.CertificationDesc IN ('National Referee Instructor' , 'Advanced Referee Instructor',
        'Intermediate Referee Instructor')
        AND ra.Current = 'Yes'
ORDER BY ra.SAR, ra.AdminID, FIELD(ra.CertificationDesc, 'National Referee Assessor' , 'Referee Assessor'), FIELD(ri.CertificationDesc, 'National Referee Instructor' , 'Advanced Referee Instructor',
        'Intermediate Referee Instructor')
         ) r;
         
SELECT 
    c.AdminID,
    c.MY,
    c.SAR,
    c.First_Name,
    c.Last_Name,
    c.City,
    c.Cell_Phone,
    c.Gender,
    c.Email,
    c.AssessorDesc,
    c.AssessorDate,
    c.InstructorDesc,
    c.InstructorDate
FROM
    `rie_candidates` c
        LEFT JOIN
    `crs_rpt_rie` rie ON c.AdminID = rie.AdminID
WHERE order_rank = 1 and
  rie.AdminID IS NULL;