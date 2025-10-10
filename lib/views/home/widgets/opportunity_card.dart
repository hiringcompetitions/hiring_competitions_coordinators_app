// ignore_for_file: sized_box_for_whitespace, non_constant_identifier_names, must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hiring_competitions_coordinators_app/views/applicants/applicants_page.dart';

class OppurtunitiesCard extends StatelessWidget {
  final String opportunityId;
  final String title;
  final String companyName;
  final List<dynamic> eligibility;
  final String category;
  final String place;
  final String payout;
  final String deadLine;
  final String createdOn;
  final bool isActive;
  final int index;

  OppurtunitiesCard({
    required this.opportunityId,
    required this.title,
    required this.companyName,
    required this.eligibility,
    required this.category,
    required this.place,
    required this.payout,
    required this.deadLine,
    required this.createdOn,
    required this.isActive,
    required this.index,
    super.key
  });

  List<Color> colors = [
    Colors.red,
    const Color.fromARGB(255, 0, 184, 6),
    Colors.orange,
  ];

  @override
  Widget build(BuildContext context) {
    // Prepare tags for passing to ApplicantsPage
    List<String> tags = [];
    if (category.isNotEmpty) tags.add(category);
    if (place.isNotEmpty) tags.add(place);
    if (payout.isNotEmpty) tags.add(payout);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: InkWell(
        onTap: () {
          HapticFeedback.heavyImpact();
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ApplicantsPage(
                opportunityId: opportunityId,
                opportunityTitle: title,
                companyName: companyName,
                tags: tags,
              ),
            ),
          );
        },
        child: Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey[200]!),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  // Company Logo
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: colors[index % 3],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text(
                        companyName.substring(0, 1).toUpperCase(),
                        style: GoogleFonts.poppins(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 12),
                  // Title and Company
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          companyName,
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            color: Colors.grey[600],
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Status Badge
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: isActive 
                          ? Color(0xFF50C878).withOpacity(0.1)
                          : Colors.red.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      isActive ? "ACTIVE" : "CLOSED",
                      style: GoogleFonts.poppins(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: isActive ? Color(0xFF50C878) : Colors.red,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),
              // Eligibility
              if (eligibility.isNotEmpty)
                Row(
                  children: [
                    Icon(Icons.school_outlined, size: 14, color: Colors.grey[600]),
                    SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        "Eligibility: ${eligibility.join(', ')}",
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w400,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              if (eligibility.isNotEmpty) SizedBox(height: 8),
              // Tags
              Wrap(
                spacing: 6,
                runSpacing: 4,
                children: [
                  if (category.isNotEmpty) _buildTag(category),
                  if (place.isNotEmpty) _buildTag(place),
                  if (payout.isNotEmpty) _buildTag(payout),
                ],
              ),
              SizedBox(height: 12),
              // Created On
              Row(
                children: [
                  Icon(Icons.calendar_today_outlined, size: 14, color: Colors.grey[600]),
                  SizedBox(width: 4),
                  Text(
                    "Created: $createdOn",
                    style: GoogleFonts.poppins(
                      fontSize: 11,
                      color: Colors.grey[500],
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 6),
              // Deadline and Action
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.schedule_outlined, size: 14, color: Colors.grey[600]),
                      SizedBox(width: 4),
                      Text(
                        "Deadline: $deadLine",
                        style: GoogleFonts.poppins(
                          fontSize: 11,
                          color: Colors.grey[500],
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                  InkWell(
                    onTap: () {
                      HapticFeedback.heavyImpact();
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ApplicantsPage(
                            opportunityId: opportunityId,
                            opportunityTitle: title,
                            companyName: companyName,
                            tags: tags,
                          ),
                        ),
                      );
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Color(0xFF4A90E2).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        "View Applicants",
                        style: GoogleFonts.poppins(
                          fontSize: 11,
                          color: Color(0xFF4A90E2),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTag(String text) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: GoogleFonts.poppins(
          fontSize: 10,
          color: Colors.grey[700],
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
