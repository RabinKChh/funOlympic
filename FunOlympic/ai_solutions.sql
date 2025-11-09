-- AI Solutions Database Schema
-- Created for AI Solutions Company Web Application

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

-- Database: `ai_solutions`

-- --------------------------------------------------------

-- Table structure for table `users`
CREATE TABLE `users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL UNIQUE,
  `password` varchar(255) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `company_name` varchar(100) NOT NULL,
  `country` varchar(50) NOT NULL,
  `created_at` timestamp DEFAULT CURRENT_TIMESTAMP,
  `status` enum('active','inactive') DEFAULT 'active',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

-- Table structure for table `products`
CREATE TABLE `products` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(200) NOT NULL,
  `description` text NOT NULL,
  `category` varchar(100) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `video_url` varchar(255) DEFAULT NULL,
  `features` text,
  `price_range` varchar(50) DEFAULT NULL,
  `status` enum('active','inactive') DEFAULT 'active',
  `created_at` timestamp DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

-- Table structure for table `feedback`
CREATE TABLE `feedback` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `product_id` int(11) DEFAULT NULL,
  `rating` int(1) NOT NULL CHECK (rating >= 1 AND rating <= 5),
  `comment` text,
  `customer_name` varchar(100) NOT NULL,
  `company_name` varchar(100) NOT NULL,
  `created_at` timestamp DEFAULT CURRENT_TIMESTAMP,
  `status` enum('approved','pending','rejected') DEFAULT 'pending',
  PRIMARY KEY (`id`),
  FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON DELETE SET NULL,
  FOREIGN KEY (`product_id`) REFERENCES `products`(`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

-- Table structure for table `contact_inquiries`
CREATE TABLE `contact_inquiries` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `company_name` varchar(100) NOT NULL,
  `country` varchar(50) NOT NULL,
  `job_title` varchar(100) NOT NULL,
  `job_details` text NOT NULL,
  `inquiry_type` enum('software_assistance','demo_request','event_inquiry','sales_representative') NOT NULL,
  `status` enum('new','in_progress','completed','closed') DEFAULT 'new',
  `created_at` timestamp DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

-- Table structure for table `events`
CREATE TABLE `events` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(200) NOT NULL,
  `description` text NOT NULL,
  `event_date` date NOT NULL,
  `event_time` time NOT NULL,
  `location` varchar(200) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` enum('upcoming','ongoing','completed') DEFAULT 'upcoming',
  `created_at` timestamp DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

-- Table structure for table `admin_users`
CREATE TABLE `admin_users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL UNIQUE,
  `password` varchar(255) NOT NULL,
  `email` varchar(100) NOT NULL,
  `role` enum('admin','moderator') DEFAULT 'admin',
  `created_at` timestamp DEFAULT CURRENT_TIMESTAMP,
  `last_login` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

-- Table structure for table `articles`
CREATE TABLE `articles` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(200) NOT NULL,
  `content` text NOT NULL,
  `author` varchar(100) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` enum('published','draft') DEFAULT 'draft',
  `created_at` timestamp DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

-- Insert sample data

-- Admin user (password: admin123)
INSERT INTO `admin_users` (`username`, `password`, `email`, `role`) VALUES
('admin', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'admin@aisolutions.com', 'admin');

-- Sample products
INSERT INTO `products` (`name`, `description`, `category`, `features`, `price_range`) VALUES
('AI Virtual Assistant', 'Intelligent virtual assistant that responds to user inquiries and provides AI-based solutions for various industries.', 'AI Solutions', 'Natural Language Processing, 24/7 Availability, Multi-language Support, Custom Integration', '$500-$2000/month'),
('Prototyping Solutions', 'Rapid prototyping tools that help speed up design, engineering, and innovation processes.', 'Development Tools', 'Quick Prototyping, Real-time Collaboration, Version Control, Export Options', '$200-$1000/project'),
('Digital Employee Experience Platform', 'Comprehensive platform to enhance digital employee experience and productivity.', 'Enterprise Solutions', 'Employee Analytics, Performance Tracking, Communication Tools, Mobile Access', '$1000-$5000/month'),
('AI-Powered Analytics', 'Advanced analytics solution using AI to provide insights and predictions for business growth.', 'Analytics', 'Predictive Analytics, Real-time Dashboards, Custom Reports, API Integration', '$800-$3000/month');

-- Sample events
INSERT INTO `events` (`title`, `description`, `event_date`, `event_time`, `location`, `status`) VALUES
('AI Solutions Demo Day', 'Join us for a comprehensive demonstration of our latest AI-powered solutions and how they can transform your business.', '2024-04-15', '14:00:00', 'Sunderland Business Centre', 'upcoming'),
('Tech Innovation Summit', 'Discover the future of AI in business at our annual innovation summit featuring industry experts and live demonstrations.', '2024-05-20', '09:00:00', 'Newcastle Conference Centre', 'upcoming'),
('Digital Transformation Workshop', 'Learn how to implement AI solutions in your organization with hands-on workshops and expert guidance.', '2024-06-10', '10:00:00', 'Online Event', 'upcoming');

-- Sample articles
INSERT INTO `articles` (`title`, `content`, `author`, `status`) VALUES
('The Future of AI in Business', 'Artificial Intelligence is revolutionizing how businesses operate. From virtual assistants to predictive analytics, AI solutions are becoming essential for companies looking to stay competitive in the digital age. Our AI-powered virtual assistant can handle customer inquiries 24/7, reducing response times and improving customer satisfaction.', 'AI Solutions Team', 'published'),
('Digital Employee Experience: A Complete Guide', 'The digital employee experience is crucial for modern organizations. Our platform provides comprehensive tools to enhance productivity, communication, and collaboration among team members. Learn how to implement effective digital solutions in your workplace.', 'Sarah Johnson', 'published'),
('Prototyping: The Key to Successful Product Development', 'Rapid prototyping is essential for successful product development. Our prototyping solutions help teams quickly iterate on ideas, test concepts, and bring products to market faster. Discover how our tools can accelerate your development process.', 'Michael Chen', 'published');

-- Sample feedback
INSERT INTO `feedback` (`rating`, `comment`, `customer_name`, `company_name`, `status`) VALUES
(5, 'Excellent AI virtual assistant that has transformed our customer service operations. Highly recommended!', 'John Smith', 'TechCorp Ltd', 'approved'),
(4, 'Great prototyping tools that helped us develop our product much faster than expected.', 'Emma Wilson', 'Innovate Solutions', 'approved'),
(5, 'The digital employee experience platform has significantly improved our team productivity.', 'David Brown', 'Global Enterprises', 'approved');

COMMIT; 