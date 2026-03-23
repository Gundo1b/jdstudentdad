        </main>
    </div>
    <div class="sidebar-overlay" id="sidebarOverlay"></div>
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            const toggleBtn = document.getElementById('toggleSidebar');
            const sidebar = document.getElementById('sidebar');
            const mainContent = document.getElementById('mainContent');
            const overlay = document.getElementById('sidebarOverlay');
            
            if (toggleBtn && sidebar && mainContent && overlay) {
                // Load persisted state
                const isCollapsed = localStorage.getItem('sidebarCollapsed') === 'true';
                if (isCollapsed) {
                    sidebar.classList.add('collapsed');
                    mainContent.classList.add('expanded');
                }
                
                toggleBtn.addEventListener('click', function() {
                    sidebar.classList.toggle('collapsed');
                    mainContent.classList.toggle('expanded');
                    overlay.classList.toggle('active');
                    localStorage.setItem('sidebarCollapsed', sidebar.classList.contains('collapsed'));
                });
                
                overlay.addEventListener('click', function() {
                    sidebar.classList.add('collapsed');
                    mainContent.classList.add('expanded');
                    overlay.classList.remove('active');
                    localStorage.setItem('sidebarCollapsed', 'true');
                });
            }
            
            // Resize handler
            window.addEventListener('resize', function() {
                if (window.innerWidth >= 768) {
                    sidebar.classList.remove('collapsed');
                    mainContent.classList.remove('expanded');
                    overlay.classList.remove('active');
                }
            });
        });
    </script>
</body>
</html>
