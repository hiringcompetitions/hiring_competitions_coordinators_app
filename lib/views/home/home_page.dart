import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:hiring_competitions_coordinators_app/backend/providers/firestore_provider.dart';
import 'package:hiring_competitions_coordinators_app/views/home/widgets/info_card.dart';
import 'package:hiring_competitions_coordinators_app/views/home/widgets/opportunity_card.dart';

class HomePage extends StatefulWidget {
  final VoidCallback? onNavigateToSearch;
  
  const HomePage({super.key, this.onNavigateToSearch});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.elasticOut,
    ));
    
    // Start animation when page loads
    Future.delayed(Duration(milliseconds: 300), () {
      if (mounted) _animationController.forward();
    });

    // Fetch total opportunities count
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<FirestoreProvider>(context, listen: false);
      provider.fetchTotalOpportunitiesCount();
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  String _formatDate(dynamic date) {
    if (date == null) return 'N/A';
    try {
      if (date is Timestamp) {
        final DateTime dateTime = date.toDate();
        return "${dateTime.year}-${dateTime.month.toString().padLeft(2, '0')}-${dateTime.day.toString().padLeft(2, '0')}";
      }
      return date.toString();
    } catch (e) {
      return 'N/A';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20),
              // Enhanced Header Section
              Container(
                margin: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Welcome back! 👋",
                          style: GoogleFonts.poppins(
                            fontSize: 16, 
                            color: Colors.grey[600],
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "Hiring Competitions",
                          style: GoogleFonts.poppins(
                            fontSize: 24, 
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.grey[200]!),
                      ),
                      child: Icon(
                        Icons.notifications_outlined,
                        color: Colors.grey[600],
                        size: 24,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 20,
              ),

              // Department Card
              Container(
                margin: EdgeInsets.symmetric(horizontal: 16),
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF667eea),
                      Color(0xFF764ba2),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0xFF667eea).withAlpha(60),
                      blurRadius: 15,
                      offset: Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white.withAlpha(40),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(
                            Icons.school_outlined,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                        SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Your Department",
                                style: GoogleFonts.poppins(
                                  fontSize: 12,
                                  color: Colors.white.withAlpha(140),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              SizedBox(height: 2),
                              Text(
                                "Computer Science and Engineering",
                                style: GoogleFonts.poppins(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.white.withAlpha(40),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            "CSE",
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),
                    Row(
                      children: [
                        // 2028 Batch Count
                        Expanded(
                          child: StreamBuilder<QuerySnapshot>(
                            stream: Provider.of<FirestoreProvider>(context, listen: false).getUsersByBatch("2028"),
                            builder: (context, snapshot) {
                              int count = 0;
                              if (snapshot.hasData) {
                                count = snapshot.data!.docs.length;
                              }
                              return Container(
                                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                                decoration: BoxDecoration(
                                  color: Colors.white.withAlpha(38),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      "$count",
                                      style: GoogleFonts.poppins(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                    Text(
                                      "2028",
                                      style: GoogleFonts.poppins(
                                        fontSize: 11,
                                        color: Colors.white.withAlpha(160),
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                        SizedBox(width: 12),
                        // 2027 Batch Count
                        Expanded(
                          child: StreamBuilder<QuerySnapshot>(
                            stream: Provider.of<FirestoreProvider>(context, listen: false).getUsersByBatch("2027"),
                            builder: (context, snapshot) {
                              int count = 0;
                              if (snapshot.hasData) {
                                count = snapshot.data!.docs.length;
                              }
                              return Container(
                                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                                decoration: BoxDecoration(
                                  color: Colors.white.withAlpha(38),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      "$count",
                                      style: GoogleFonts.poppins(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                    Text(
                                      "2027",
                                      style: GoogleFonts.poppins(
                                        fontSize: 11,
                                        color: Colors.white.withAlpha(160),
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                        SizedBox(width: 12),
                        // 2026 Batch Count
                        Expanded(
                          child: StreamBuilder<QuerySnapshot>(
                            stream: Provider.of<FirestoreProvider>(context, listen: false).getUsersByBatch("2026"),
                            builder: (context, snapshot) {
                              int count = 0;
                              if (snapshot.hasData) {
                                count = snapshot.data!.docs.length;
                              }
                              return Container(
                                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                                decoration: BoxDecoration(
                                  color: Colors.white.withAlpha(38),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      "$count",
                                      style: GoogleFonts.poppins(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                    Text(
                                      "2026",
                                      style: GoogleFonts.poppins(
                                        fontSize: 11,
                                        color: Colors.white.withAlpha(160),
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20),
              // Info Cards Section
              AnimatedBuilder(
                animation: _scaleAnimation,
                builder: (context, child) {
                  return Transform.scale(
                    scale: _scaleAnimation.value,
                    child: Consumer<FirestoreProvider>(
                      builder: (context, provider, child) {
                        return StreamBuilder<QuerySnapshot>(
                          stream: provider.getOpportunities(),
                          builder: (context, snapshot) {
                            int totalCount = provider.totalOpportunities;
                            int activeCount = 0;
                            
                            if (snapshot.hasData) {
                              activeCount = snapshot.data!.docs.where((doc) {
                                final data = doc.data() as Map<String, dynamic>;
                                return data['isActive'] == true;
                              }).length;
                            }

                            return Container(
                              height: 164,
                              margin: EdgeInsets.symmetric(horizontal: 16),
                              child: Row(
                                children: [
                                  // Total Opportunities Card
                                  InfoCard(
                                    title: "Total\nOpportunities",
                                    count: "$totalCount",
                                    icon1: Icons.trending_up,
                                    icon2: Icons.work_outline,
                                    backgroundColors: [
                                      Color(0xFF4A90E2),
                                      Color(0xFF357ABD),
                                    ],
                                  ),
                                  SizedBox(width: 10,),
                                  InfoCard(
                                    title: "Active\nOpportunities",
                                    count: "$activeCount",
                                    icon1: Icons.notifications_active_outlined,
                                    icon2: Icons.work_outline,
                                    backgroundColors: [
                                      Color.fromARGB(255, 226, 74, 74),
                                      Color.fromARGB(255, 189, 53, 53),
                                    ],
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                    ),
                  );
                },
              ),
              SizedBox(height: 24),
              // Opportunities List with Enhanced Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Recent Opportunities",
                      style: GoogleFonts.poppins(
                        fontSize: 18, 
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        // Navigate to search tab to view all opportunities
                        widget.onNavigateToSearch?.call();
                      },
                      child: Text(
                        "View All",
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF4A90E2),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 12,),
              Consumer<FirestoreProvider>(
                builder: (context, provider, child) {
                  return StreamBuilder<QuerySnapshot>(
                    stream: provider.getOpportunities(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Center(
                          child: Padding(
                            padding: const EdgeInsets.all(20.0),
                            child: CircularProgressIndicator(
                              color: Color(0xFF4A90E2),
                            ),
                          ),
                        );
                      }

                      if (snapshot.hasError) {
                        return Center(
                          child: Padding(
                            padding: const EdgeInsets.all(20.0),
                            child: Text(
                              "Error loading opportunities",
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                color: Colors.red,
                              ),
                            ),
                          ),
                        );
                      }

                      if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                        return Center(
                          child: Padding(
                            padding: const EdgeInsets.all(40.0),
                            child: Column(
                              children: [
                                Icon(
                                  Icons.work_off_outlined,
                                  size: 64,
                                  color: Colors.grey[400],
                                ),
                                SizedBox(height: 16),
                                Text(
                                  "No opportunities yet",
                                  style: GoogleFonts.poppins(
                                    fontSize: 16,
                                    color: Colors.grey[600],
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }

                      // Sort opportunities by timestamp (most recent first) and take only 6
                      final allOpportunities = snapshot.data!.docs;
                      allOpportunities.sort((a, b) {
                        final aData = a.data() as Map<String, dynamic>;
                        final bData = b.data() as Map<String, dynamic>;
                        final aTimestamp = aData['timestamp'];
                        final bTimestamp = bData['timestamp'];
                        
                        if (aTimestamp == null) return 1;
                        if (bTimestamp == null) return -1;
                        
                        if (aTimestamp is Timestamp && bTimestamp is Timestamp) {
                          return bTimestamp.compareTo(aTimestamp); // Descending order (newest first)
                        }
                        return 0;
                      });
                      
                      final opportunities = allOpportunities.take(6).toList();

                      return ListView.builder(
                        itemCount: opportunities.length,
                        physics: NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          final doc = opportunities[index];
                          final data = doc.data() as Map<String, dynamic>;
                          
                          return OppurtunitiesCard(
                            opportunityId: doc.id,
                            title: data['title'] ?? 'Untitled',
                            companyName: data['organization'] ?? 'Unknown',
                            eligibility: data['eligibility'] ?? [],
                            category: data['category'] ?? '',
                            place: data['location'] ?? '',
                            payout: data['payout'] ?? '',
                            deadLine: _formatDate(data['lastdate']),
                            createdOn: _formatDate(data['timestamp']),
                            isActive: data['isActive'] ?? false,
                            index: index,
                          );
                        },
                      );
                    },
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
