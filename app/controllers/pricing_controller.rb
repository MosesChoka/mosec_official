class PricingController < ApplicationController
  def index
    @packages = [
      {
        name: "Business Launch",
        description: "Get online and reach more customers",
        price: "35,000",
        icon: "rocket",
        features: [
          "Professional website (up to 5 pages)",
          "Mobile responsive design",
          "Whatsaap integration"
        ],
        button: "Learn More",
        featured:false
      },

      {
        name: "Business Growth",
        description: "Grow your business with better visibility.",
        price: "60,000",
        icon: "chart",
        features: [
          "Professional website (up to 10 pages)",
          "Advanced SEO setup",
          "Google Analytics integration"
        ],
        button: "Choose This Plan",
        featured: true
      },

      {
        name: "Digital Transformation",
        description: "A complete digital solution.",
        price: "120,000+",
        icon: "gem",
        features: [
          "Custom web application",
          "Data analytics & dashboards",
          "Digital marketing strategy"
        ],
       button: "Talk to Us",
       featured: false
      }
    ]


    @services = [
      {
        name: "Website Development",
        description: "Professional websites and custom applications.",
        price: "15,000",
        icon: "code"
      },
      {
        name: "Data Analytics",
        description: "Data cleaning, analysis and visualization.",
        price: "5,000",
        icon: "chart-no-axes-combined"
      },
      {
        name: "Research & Analysis",
        description: "Research, statistical analysis and reporting.",
        price: "5,000",
        icon: "file-chart-line"
      },
      {
        name: "Digital Marketing",
        description: "SEO, social media and online advertising.",
        price: "3,000",
        icon: "megaphone"
      }
    ]
    
    @maintenance_plans = [
      {
        name: "Essential",
        description: "Keep your website secure and up to date.",
        price: 3000,
        features: [
          "Basic website updates",
          "Security and functionality checks",
          "Technical support"
        ]
      },
      {
    
        name: "Growth",
        description: "Ongoing support to keep your website performing.",
        price: 8000,
        features: [
          "Everything in Essential",
          "Content and website updates",
          "Performance monitoring",
          "Priority technical support"
        ]
      },
      {
        name: "Premium",
        description: "Comprehensive support for growing digital businesses.",
        price: 15000,
        features: [
          "Everything in Growth",
          "Advanced website maintenance",
          "Regular performance optimization",
          "Priority support and consultation"
        ]
      }
    ]
  end
end
