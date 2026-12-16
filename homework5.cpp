/**
 * @file homework5.cpp
 * @author Micahel Gamli(gamlimj@miamioh.edu)
 * @brief 
 * @version 0.1
 * @date 2026-11-08
 * 
 * @copyright Copyright (c) 2026
 * 
 */

#include <iostream>
#include <string>
#include <algorithm>

#define MYSQLPP_MYSQL_HEADERS_BURIED
#include <mysql++/mysql++.h>
#include "Movie.h"

const std::string HTMLHeader = 
    "Content-Type: text/html\r\n\r\n"
    "<!DOCTYPE html>\n"
    "<html>\n"
    "<head>\n"
    "<link type='text/css' rel='stylesheet' href='movie.css'/>\n"
    "</head>\n"
    "<body>";

const std::string HTMLFooter = "</body>\n</html>";

std::string url_decode(std::string str) {
    size_t pos = 0;
    while ((pos = str.find_first_of("%+", pos)) != std::string::npos) {
        switch (str.at(pos)) {
            case '+': 
                str.replace(pos, 1, " ");
                break;
            case '%': {
                if (pos + 2 < str.length()) {
                    std::string hex = str.substr(pos + 1, 2);
                    char ascii = static_cast<char>(std::stoi(hex, nullptr, 16));
                    str.replace(pos, 3, 1, ascii);
                }
                break;
            }
        }
        pos++;
    }
    return str;
}

std::string getParam(const std::string& input, const std::string& key) {
    size_t start = input.find(key + "=");
    if (start == std::string::npos) {
        return "";
    }
    start += key.length() + 1;
    size_t end = input.find("&", start);
    std::string val = (end == std::string::npos) ? 
        input.substr(start) : input.substr(start, end - start);
    
    val.erase(std::remove(val.begin(), val.end(), '\r'), val.end());
    val.erase(std::remove(val.begin(), val.end(), '\n'), val.end());
    return url_decode(val);
}

void buildQueryConditions(mysqlpp::Query& query, const std::string& line) {
    std::string title = getParam(line, "title");
    std::string genre = getParam(line, "genre");
    std::string startYearStr = getParam(line, "startYear");
    std::string endYearStr = getParam(line, "endYear");

    if (!title.empty()) {
        query << " AND title LIKE " << mysqlpp::quote << ("%" + title + "%");
    }
    if (!genre.empty()) {
        query << " AND genres LIKE " << mysqlpp::quote << ("%" + genre + "%");
    }
    if (!startYearStr.empty()) {
        query << " AND year >= " << std::stoi(startYearStr);
    }
    if (!endYearStr.empty()) {
        query << " AND year <= " << std::stoi(endYearStr);
    }
}

void executeAndRenderQuery(const std::string& line) {
    try {
        mysqlpp::Connection myDB("movies_db", "localhost",
                             "movieuser", "YourStrongPassword");
        mysqlpp::Query query = myDB.query();
        query << "SELECT * FROM Movies WHERE 1=1";

        buildQueryConditions(query, line);

        mysqlpp::StoreQueryResult res = query.store();
        for (const auto& row : res) {
            Movie m(row[0], std::string(row[1]), row[2],
                    std::string(row[3]), row[4], row[5], row[6]);
            m.printAsHtml(std::cout);
        }
    } catch (const std::exception& er) {
        std::cout << "<!-- DB Error: " << er.what() << " -->\n";
    }
}

int main() {
    std::cout << HTMLHeader << std::endl;

    std::string line;
    if (std::getline(std::cin, line)) {
        executeAndRenderQuery(line);
    }

    std::cout << HTMLFooter << std::endl;
    return 0;
}
