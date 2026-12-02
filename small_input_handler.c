/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   small_input_handler.c                              :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: aisfi <marvin@42.fr>                       +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2026/11/28 16:09:22 by aisfi             #+#    #+#             */
/*   Updated: 2026/12/02 14:02:08 by nguerrab         ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

#include "push_swap.h"

static void	tree_nbr(t_ctr *s)
{
	int	f;
	int	se;
	int	t;

	f = s->a->arr[s->a->head];
	se = s->a->arr[(s->a->head + 1) % s->a->capacity];
	t = s->a->arr[(s->a->head + 2) % s->a->capacity];
	if (se > f && se > t && t > f)//132
	{
		sa(s);//312
		ra(s);
	}
	if (t > f && t > se && se < f)//213
		sa(s);
	if (se > f && se > t && f > t)//231
		rra(s);
	if (f > se && f > t && t > se)//312
		ra(s);
	if (f > se && f > t && t < se)//321
	{
		sa(s);
		rra(s);
	}
}

int	small_nbr_sort(t_ctr *s)
{	
	if (s->a->size < 4)
	{
		if (s->a->size == 2)
			sa(s);
		else if (s->a->size == 3)
			tree_nbr(s);
		return (1);
	}
	return (0);
}
