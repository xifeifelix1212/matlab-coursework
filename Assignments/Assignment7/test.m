clear, clc
f = @(t,y) 0.2 .* y .* (1-y./100)
y = -10:.1:125;
changeInY = f(0,y);
hold on
plot(y, changeInY)
plot([-10 125],[0 0], '-.k')
plot(0,0, 'ok', 'LineWidth',4)
plot(100,0, 'ok', 'LineWidth',4)

scale = 5;

test_point = -10;
normalized_vector = scale*f(0,test_point)/abs(f(0,test_point));
quiver(test_point, 0, normalized_vector ,0, 'LineWidth',2)


test_point = 10;
normalized_vector = scale*f(0,test_point)/abs(f(0,test_point));
quiver(test_point, 0, normalized_vector ,0, 'LineWidth',2)

test_point = 90;
normalized_vector = scale*f(0,test_point)/abs(f(0,test_point));
quiver(test_point, 0, normalized_vector ,0, 'LineWidth',2)


test_point = 110;
normalized_vector = scale*f(0,test_point)/abs(f(0,test_point));
quiver(test_point, 0, normalized_vector ,0, 'LineWidth',2)
hold off
