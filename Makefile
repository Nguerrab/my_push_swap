# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    Makefile                                           :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: nguerrab <nguerrab@student.1337.ma>        +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2026/10/23 14:00:29 by nguerrab          #+#    #+#              #
#    Updated: 2026/12/03 17:00:40 by nguerrab         ###   ########.fr        #
#                                                                              #
# **************************************************************************** #

NAME = push_swap
B_NAME = checker

CC = cc
FLAGS = -Wall -Wextra -Werror

SRC = main/main.c algo/chunk_sort.c algo/radix_sort_lsd.c algo/select_sort.c printf/ft_manita.c printf/ft_printf.c printf/ft_printf_char.c printf/ft_printf_float.c printf/ft_printf_nbr.c printf/ft_printf_str.c main/disorder.c main/push_swap.c main/bench.c src/bench_U.c src/chunk_U.c src/main_U2.c src/main_U3.c src/main_U.c src/op_stack.c src/op_stack_r.c src/small_input_handler.c src/stack_U2.c src/stack_U.c

B_SRC = bonus/checker.c bonus/cr_main.c bonus/cr_main_U3.c bonus/cr_main_U.c bonus/cr_op_stack.c bonus/cr_op_stack_r.c bonus/cr_stack_U2.c bonus/cr_stack_U.c bonus/get_next_line.c bonus/get_next_line_utils.c

B_OBJC = $(B_SRC:%.c=%.o)
OBJC = $(SRC:%.c=%.o)

.PHONY: clean

all: $(NAME)
bonus: $(B_NAME)

$(NAME): $(OBJC)
	$(CC) $(FLAGS) $(OBJC) -o $(NAME)

$(B_NAME): $(B_OBJC)
	$(CC) $(FLAGS) $(B_OBJC) -o $(B_NAME)
 
$(OBJC): header/push_swap.h
$(B_OBJC): header/cr_push_swap.h

%.o: %.c
	$(CC) $(FLAGS) -c $< -o $@

clean:
	rm -f $(OBJC) $(B_OBJC)

fclean:	clean
	rm -rf push_swap checker

re: fclean all
